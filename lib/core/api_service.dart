
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  final Dio _dio;
  static final ApiService _instance = ApiService._internal();

  factory ApiService() {
    return _instance;
  }

  ApiService._internal() : _dio = Dio(BaseOptions(
    baseUrl: dotenv.env['API_BASE_URL'] ?? 'http://127.0.0.1:8000/api',
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 3),
  )) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('access_token');
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (DioException e, handler) async {
        if (e.response?.statusCode == 401) {
          final prefs = await SharedPreferences.getInstance();
          final refreshToken = prefs.getString('refresh_token');

          if (refreshToken != null) {
            try {
              // Create a new Dio instance for the refresh token request to avoid interceptor loop
              final refreshDio = Dio(BaseOptions(baseUrl: dotenv.env['API_BASE_URL'] ?? 'http://127.0.0.1:8000'));
              final response = await refreshDio.post('api/auth/jwt/refresh/', data: {'refresh': refreshToken});

              if (response.statusCode == 200) {
                final newAccessToken = response.data['access'];
                await prefs.setString('access_token', newAccessToken);

                // Retry the original request with the new token
                e.requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';
                final retryResponse = await _dio.fetch(e.requestOptions);
                return handler.resolve(retryResponse);
              }
            } on DioException {
              // If refresh fails, logout
              await prefs.remove('access_token');
              await prefs.remove('refresh_token');
              // The UI will react to the auth state change and redirect to login
            }
          }
        }
        return handler.next(e);
      },
    ));
  }

  Dio get dio => _dio;
}
