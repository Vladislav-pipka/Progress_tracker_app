
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';

// Provider for the AuthService instance
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

// Provider to check the authentication state
final authStateProvider = FutureProvider<bool>((ref) async {
  return ref.watch(authServiceProvider).isAuthenticated();
});
