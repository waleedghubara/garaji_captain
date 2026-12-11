import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../home/captain_status_provider.dart';
import 'vehicle_policy.dart';

sealed class VehicleOutcome {
  const VehicleOutcome();
}

class VehicleSaved extends VehicleOutcome {
  const VehicleSaved(this.vehicle, {required this.returnedToReview});

  final Vehicle vehicle;

  final bool returnedToReview;
}

class VehicleDeleted extends VehicleOutcome {
  const VehicleDeleted();
}

class VehicleDefaultSet extends VehicleOutcome {
  const VehicleDefaultSet();
}

class VehicleRejected extends VehicleOutcome {
  const VehicleRejected(this.kind, this.messageAr, {this.field});

  final VehicleRejection kind;
  final String messageAr;

  final String? field;
}

class ProfileActions {
  const ProfileActions({required this.setDefaultVehicle, required this.refresh});

  final Future<void> Function(int vehicleId) setDefaultVehicle;

  final Future<void> Function() refresh;
}

final profileActionsProvider = Provider<ProfileActions>((ref) {
  final auth = ref.watch(authControllerProvider);
  return ProfileActions(
    setDefaultVehicle: (id) => auth.updateProfile(defaultVehicleId: id),
    refresh: auth.refreshMe,
  );
});

class VehiclesNotifier extends AsyncNotifier<List<Vehicle>> {
  StreamSubscription<PushEvent>? _push;

  @override
  Future<List<Vehicle>> build() async {
    final auth = ref.watch(authStateProvider);
    if (!auth.isAuthenticated) return const [];

    _push = ref
        .read(pushBusProvider)
        .of<AccountStatusEvent>()
        .where((event) => event.vehicleId != null)
        .listen((_) => unawaited(refresh()));
    ref.onDispose(() => _push?.cancel());

    return ref.read(captainApiProvider).vehicles();
  }

  Future<String?> refresh() async {
    final previous = state.value;
    try {
      final next = await ref.read(captainApiProvider).vehicles();
      if (!ref.mounted) return null;
      state = AsyncValue.data(next);
      ref.invalidate(captainVehiclesProvider);
      return null;
    } catch (error, stack) {
      if (!ref.mounted) return null;
      if (previous == null) state = AsyncValue.error(error, stack);
      return ErrorView.messageFor(error);
    }
  }

  Future<VehicleOutcome> create(VehicleDraft draft) async {
    final rejected = _firstError(draft, creating: true);
    if (rejected != null) return rejected;

    try {
      final vehicle = await ref.read(captainApiProvider).createVehicle(
            fields: VehiclePolicy.fields(draft),
            images: VehiclePolicy.imagePaths(draft),
          );
      await _afterMutation(presenceMayChange: false);
      return VehicleSaved(vehicle, returnedToReview: false);
    } on ApiException catch (error) {
      return _reject(error);
    } catch (error) {
      return _unexpected(error);
    }
  }

  Future<VehicleOutcome> edit(Vehicle original, VehicleDraft draft) async {
    final rejected = _firstError(draft, creating: false);
    if (rejected != null) return rejected;

    final changed = VehiclePolicy.changedFields(original, draft);
    final images = VehiclePolicy.imagePaths(draft);
    if (changed.isEmpty && images.isEmpty) {
      return const VehicleRejected(
        VehicleRejection.validation,
        VehiclePolicy.nothingToUpdate,
      );
    }

    final review = VehiclePolicy.returnsToReview(
      changed: changed,
      imagesChanged: images.isNotEmpty,
    );

    try {
      final vehicle = await ref.read(captainApiProvider).updateVehicle(
            original.id,
            fields: changed,
            images: images,
          );
      final returned = review ||
          (vehicle.status == ApprovalStatus.pending &&
              original.status != ApprovalStatus.pending);
      await _afterMutation(presenceMayChange: returned);
      return VehicleSaved(vehicle, returnedToReview: returned);
    } on ApiException catch (error) {
      return _reject(error, resyncOnStale: true);
    } catch (error) {
      return _unexpected(error);
    }
  }

  Future<VehicleOutcome> delete(int vehicleId) async {
    try {
      await ref.read(captainApiProvider).deleteVehicle(vehicleId);
      await _afterMutation(presenceMayChange: true);
      return const VehicleDeleted();
    } on ApiException catch (error) {
      final rejected = _reject(error, resyncOnStale: true);
      if (rejected.kind == VehicleRejection.locked) {
        _refreshStatusIfAlive();
        return VehicleRejected(
          VehicleRejection.locked,
          VehiclePolicy.deleteLockedMessage,
        );
      }
      return rejected;
    }
  }

  Future<VehicleOutcome> setDefault(Vehicle vehicle) async {
    final blocked = VehiclePolicy.setDefaultBlockedReason(vehicle);
    if (blocked != null) {
      return VehicleRejected(VehicleRejection.notApproved, blocked);
    }

    try {
      await ref.read(profileActionsProvider).setDefaultVehicle(vehicle.id);
      await _afterMutation(presenceMayChange: false);
      return const VehicleDefaultSet();
    } on ApiException catch (error) {
      return _reject(error, resyncOnStale: true);
    } catch (error) {
      return _unexpected(error);
    }
  }

  VehicleRejected? _firstError(VehicleDraft draft, {required bool creating}) {
    final errors = VehiclePolicy.validate(draft, creating: creating);
    if (errors.isEmpty) return null;
    final first = errors.entries.first;
    return VehicleRejected(
      VehicleRejection.validation,
      first.value,
      field: first.key,
    );
  }

  Future<void> _afterMutation({required bool presenceMayChange}) async {
    await refresh();
    if (!ref.mounted) return;

    ref.invalidate(captainVehiclesProvider);
    if (presenceMayChange) {
      _refreshStatusIfAlive();
      unawaited(_refreshProfileQuietly());
    }
  }

  void _refreshStatusIfAlive() {
    if (ref.exists(captainStatusProvider)) {
      unawaited(ref.read(captainStatusProvider.notifier).refresh());
    }
  }

  Future<void> _refreshProfileQuietly() async {
    try {
      await ref.read(profileActionsProvider).refresh();
    } catch (_) {
    }
  }

  VehicleRejected _unexpected(Object error) {
    if (error is FileSystemException) {
      return const VehicleRejected(
        VehicleRejection.other,
        'تعذّر قراءة الصورة — اخترها مجدّداً',
        field: 'images',
      );
    }
    return VehicleRejected(VehicleRejection.other, ErrorView.messageFor(error));
  }

  VehicleRejected _reject(ApiException error, {bool resyncOnStale = false}) {
    final kind = VehiclePolicy.classify(error);
    if (resyncOnStale &&
        (kind == VehicleRejection.notFound ||
            kind == VehicleRejection.notApproved)) {
      unawaited(refresh());
    }

    if (kind == VehicleRejection.validation) {
      final keys = error.errors?.keys;
      final field = (keys == null || keys.isEmpty) ? null : keys.first;
      final message =
          (field == null ? null : error.fieldError(field)) ?? error.messageAr;
      if (message == VehiclePolicy.nothingToUpdate) {
        return VehicleRejected(kind, message);
      }
      return VehicleRejected(
        kind,
        message,
        field: field == 'file' ? 'images' : field,
      );
    }

    return VehicleRejected(kind, ErrorView.messageFor(error));
  }
}

final vehiclesProvider = AsyncNotifierProvider<VehiclesNotifier, List<Vehicle>>(
  VehiclesNotifier.new,
);
