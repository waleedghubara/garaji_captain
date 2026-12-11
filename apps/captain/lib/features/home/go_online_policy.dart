import 'package:garaji_core/garaji_core.dart';

enum GoOnlineNeeds {
  nothing,

  vehicle,

  vehicleAndRoute,
}

const List<CaptainMode> onlineModes = [CaptainMode.fullCar, CaptainMode.seats];

enum ModeRejection {
  locked,

  account,

  wallet,

  validation,

  network,

  other,
}

class GoOnlinePolicy {
  const GoOnlinePolicy._();

  static GoOnlineNeeds needsFor(CaptainMode mode) => switch (mode) {
        CaptainMode.fullCar => GoOnlineNeeds.vehicle,
        CaptainMode.seats => GoOnlineNeeds.vehicleAndRoute,
        CaptainMode.offline || CaptainMode.unknown => GoOnlineNeeds.nothing,
      };

  static List<CaptainMode> allowedModes(List<Vehicle> vehicles) {
    final approved = eligible(vehicles);
    if (approved.isEmpty) return const [CaptainMode.fullCar, CaptainMode.seats];

    return [
      for (final mode in onlineModes)
        if (approved.any((vehicle) => vehicle.serves(mode))) mode,
    ];
  }

  static String? validate({
    required CaptainMode mode,
    int? vehicleId,
    int? fromGovernorateId,
    int? toGovernorateId,
  }) {
    final needs = needsFor(mode);
    if (needs == GoOnlineNeeds.nothing) return null;

    if (vehicleId == null) return 'اختر المركبة التي ستعمل بها';
    if (needs == GoOnlineNeeds.vehicle) return null;

    if (fromGovernorateId == null) return 'اختر محافظة الانطلاق';
    if (toGovernorateId == null) return 'اختر محافظة الوصول';
    if (fromGovernorateId == toGovernorateId) {
      return 'محافظة الوصول يجب أن تختلف عن محافظة الانطلاق';
    }

    return null;
  }

  static List<Vehicle> eligible(List<Vehicle> vehicles, {CaptainMode? mode}) => vehicles
      .where((vehicle) => vehicle.isApproved && vehicle.isActive && (mode == null || vehicle.serves(mode)))
      .toList(growable: false);

  static int? preselectedVehicle(
    List<Vehicle> vehicles, {
    int? currentVehicleId,
    CaptainMode? mode,
  }) {
    final options = eligible(vehicles, mode: mode);
    if (options.isEmpty) return null;

    if (currentVehicleId != null &&
        options.any((vehicle) => vehicle.id == currentVehicleId)) {
      return currentVehicleId;
    }

    for (final vehicle in options) {
      if (vehicle.isDefault) return vehicle.id;
    }

    return options.length == 1 ? options.first.id : null;
  }

  static int vehicleSeats(Vehicle vehicle) {
    final own = vehicle.seatsCount;
    if (own != null && own > 0) return own;
    final type = vehicle.vehicleType?.seatsCount;
    return type != null && type > 0 ? type : 4;
  }

  static List<int> seatsOptions(Vehicle vehicle) =>
      [for (var count = vehicleSeats(vehicle); count >= 1; count--) count];

  static int preselectedSeats(
    Vehicle vehicle, {
    int? currentVehicleId,
    int? currentSeats,
  }) {
    final all = vehicleSeats(vehicle);
    if (currentVehicleId == vehicle.id &&
        currentSeats != null &&
        currentSeats >= 1 &&
        currentSeats <= all) {
      return currentSeats;
    }
    return all;
  }

  static String seatsLabel(int count) => switch (count) {
        1 => 'مقعد واحد',
        2 => 'مقعدان',
        >= 3 && <= 10 => '$count مقاعد',
        _ => '$count مقعداً',
      };

  static ModeRejection classify(Object error) {
    if (error is! ApiException) return ModeRejection.other;
    if (error.isNetwork) return ModeRejection.network;

    return switch (error.errorCode) {
      ErrorCodes.modeLocked => ModeRejection.locked,
      ErrorCodes.walletLocked => ModeRejection.wallet,
      ErrorCodes.accountPending ||
      ErrorCodes.accountSuspended =>
        ModeRejection.account,
      ErrorCodes.validation ||
      ErrorCodes.sameGovernorate ||
      ErrorCodes.vehicleNotApproved ||
      ErrorCodes.vehicleServiceNotAllowed =>
        ModeRejection.validation,
      _ => ModeRejection.other,
    };
  }

  static String describe(
    CaptainStatus status, {
    Vehicle? vehicle,
    String? fromName,
    String? toName,
  }) {
    if (!status.isOnline) return 'أنت غير متصل';

    final seatsOffered = status.mode == CaptainMode.seats ? status.seatsOffered : null;
    final parts = <String>[
      'متصل',
      StatusLabels.captainMode(status.mode),
      if (seatsOffered != null) 'المعروض ${seatsLabel(seatsOffered)}',
      if (vehicle != null) '${vehicle.displayName} ${vehicle.plateNumber}',
      if (status.mode == CaptainMode.seats &&
          fromName != null &&
          toName != null)
        '$fromName ← $toName',
    ];

    return parts.join(' — ');
  }
}
