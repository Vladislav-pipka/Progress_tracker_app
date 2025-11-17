
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/user.dart';
import '../services/profile_service.dart';

part 'profile_provider.g.dart';

@riverpod
ProfileService profileService(ProfileServiceRef ref) {
  return ProfileService();
}

@riverpod
class UserProfile extends _$UserProfile {
  @override
  Future<User> build() {
    return ref.watch(profileServiceProvider).getProfile();
  }

  Future<void> updateProfile(User user) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return ref.read(profileServiceProvider).updateProfile(user);
    });
  }
}
