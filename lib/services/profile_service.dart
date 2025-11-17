
import 'package:dio/dio.dart';
import '../core/api_service.dart';
import '../models/user.dart';

class ProfileService {
  final Dio _dio = ApiService().dio;

  Future<User> getProfile() async {
    try {
      final response = await _dio.get('api/auth/users/me/');
      return User.fromJson(response.data);
    } catch (e) {
      print(e);
      throw Exception('Failed to load profile');
    }
  }

  Future<User> updateProfile(User user) async {
    try {
      // Djoser uses the same endpoint for GET and PUT/PATCH
      final response = await _dio.put('api/auth/users/me/', data: user.toJson());
      return User.fromJson(response.data);
    } catch (e) {
      print(e);
      throw Exception('Failed to update profile');
    }
  }
}
