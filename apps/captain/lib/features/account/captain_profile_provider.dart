import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

final captainProfileProvider = Provider<Captain?>((ref) {
  final state = ref.watch(authStateProvider);
  return state.session?.captain;
});

enum CaptainGate { approved, pending, rejected, suspended, unknown }

final captainGateProvider = Provider<CaptainGate>((ref) {
  final captain = ref.watch(captainProfileProvider);
  if (captain == null) return CaptainGate.unknown;

  if (captain.isSuspended) return CaptainGate.suspended;

  return switch (captain.status) {
    AccountStatus.approved => CaptainGate.approved,
    AccountStatus.rejected => CaptainGate.rejected,
    AccountStatus.pending => CaptainGate.pending,
    AccountStatus.unknown => CaptainGate.unknown,
  };
});

Future<void> refreshCaptainProfile(AuthController auth) => auth.refreshMe();
