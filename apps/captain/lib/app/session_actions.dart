import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../features/home/captain_status_provider.dart';

sealed class LogoutOutcome {
  const LogoutOutcome();
}

class LoggedOut extends LogoutOutcome {
  const LoggedOut();
}

class LogoutRefused extends LogoutOutcome {
  const LogoutRefused(this.messageAr);

  final String messageAr;
}

sealed class DeleteOutcome {
  const DeleteOutcome();
}

class DeleteSucceeded extends DeleteOutcome {
  const DeleteSucceeded();
}

class DeleteRefused extends DeleteOutcome {
  const DeleteRefused(this.messageAr, {required this.blocked});

  final String messageAr;

  final bool blocked;
}

class SessionPolicy {
  const SessionPolicy._();

  static const String inTripMessageAr =
      'أنهِ رحلتك الحالية أوّلاً — لا يمكن الخروج وأنت في رحلة';

  static String? leaveBlockReason(CaptainStatus? status) =>
      status?.currentTripId != null ? inTripMessageAr : null;
}

abstract class SessionActions {
  const SessionActions();

  String? get leaveBlockReason => null;

  Future<LogoutOutcome> logout();

  Future<DeleteOutcome> deleteAccount();
}

class RealSessionActions extends SessionActions {
  const RealSessionActions({
    required this.goOffline,
    required this.serverLogout,
    required this.serverDelete,
    this.leaveBlock = _noBlock,
    this.resyncStatus = _nothing,
  });

  final Future<String?> Function() goOffline;

  final Future<void> Function() serverLogout;

  final Future<void> Function() serverDelete;

  final String? Function() leaveBlock;

  final Future<void> Function() resyncStatus;

  @override
  String? get leaveBlockReason => leaveBlock();

  @override
  Future<LogoutOutcome> logout() async {
    final block = leaveBlock();
    if (block != null) return LogoutRefused(block);
    final serverBlock = await goOffline();
    if (serverBlock != null) {
      await resyncStatus();
      return LogoutRefused(serverBlock);
    }
    await serverLogout();
    return const LoggedOut();
  }

  @override
  Future<DeleteOutcome> deleteAccount() async {
    final block = leaveBlock();
    if (block != null) return DeleteRefused(block, blocked: true);
    final serverBlock = await goOffline();
    if (serverBlock != null) {
      await resyncStatus();
      return DeleteRefused(serverBlock, blocked: true);
    }
    try {
      await serverDelete();
      return const DeleteSucceeded();
    } on ApiException catch (error) {
      await resyncStatus();
      final blocked = error.hasCode(ErrorCodes.accountDeleteBlocked);
      final reason = error.dataValue<String>('reason');
      return DeleteRefused(
        (reason != null && reason.trim().isNotEmpty)
            ? reason
            : ErrorView.messageFor(error),
        blocked: blocked,
      );
    } catch (error) {
      await resyncStatus();
      return DeleteRefused(ErrorView.messageFor(error), blocked: false);
    }
  }

  static String? _noBlock() => null;

  static Future<void> _nothing() async {}
}

Future<String?> goOfflineIfOnline(Ref ref) async {
  if (!ref.exists(captainStatusProvider)) return null;
  final status = ref.read(captainStatusProvider).value;
  if (status == null || !status.isOnline) return null;
  try {
    await ref.read(captainApiProvider).setStatus(mode: CaptainMode.offline.value);
  } on ApiException catch (error) {
    if (error.hasCode(ErrorCodes.modeLocked)) return SessionPolicy.inTripMessageAr;
  } catch (_) {
  }
  return null;
}

String? leaveBlockFor(Ref ref) {
  if (!ref.exists(captainStatusProvider)) return null;
  return SessionPolicy.leaveBlockReason(ref.read(captainStatusProvider).value);
}

Future<void> resyncStatusIfLoaded(Ref ref) async {
  if (!ref.exists(captainStatusProvider)) return;
  try {
    await ref.read(captainStatusProvider.notifier).refresh();
  } catch (_) {
  }
}

final sessionActionsProvider = Provider<SessionActions>(
  (ref) => RealSessionActions(
    goOffline: () => goOfflineIfOnline(ref),
    serverLogout: () => ref.read(authControllerProvider).logout(),
    serverDelete: () => ref.read(authControllerProvider).deleteAccount(),
    leaveBlock: () => leaveBlockFor(ref),
    resyncStatus: () => resyncStatusIfLoaded(ref),
  ),
);
