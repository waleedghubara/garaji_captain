import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'profile_policy.dart';

typedef SaveProfile = Future<void> Function(ProfileChanges changes);

final profileSaverProvider = Provider<SaveProfile>((ref) {
  final auth = ref.watch(authControllerProvider);
  return (changes) => auth.updateProfile(
        name: changes.name,
        email: changes.email,
        profileImagePath: changes.imagePath,
      );
});
