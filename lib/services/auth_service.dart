
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/api_service.dart';

class AuthService {
  final Dio _dio = ApiService().dio;

  Future<bool> login(String email, String password) async {
    try {
      // Djoser is likely configured to use username for login.
      // We are passing the content of the email field as the username.
      final response = await _dio.post('api/auth/jwt/create/', data: {
        'username': email,
        'password': password,
      });

      if (response.statusCode == 200 && response.data != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('access_token', response.data['access']);
        await prefs.setString('refresh_token', response.data['refresh']);
        return true;
      }
      return false;
    } catch (e) {
      print(e); // Handle error properly
      return false;
    }
  }

  Future<bool> register(String email, String firstName, String password) async {
    try {
      // djoser expects 'username', we are using the 'firstName' field from the form as username
      await _dio.post('api/auth/users/', data: {
        'email': email,
        'username': firstName,
        'password': password,
      });
      return true;
    } catch (e) {
      print(e); // Handle error properly
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    await prefs.remove('refresh_token');
  }

  Future<bool> isAuthenticated() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token') != null;
  }
}
