
import 'package:dio/dio.dart';
import '../core/api_service.dart';
import '../models/goal.dart';

class GoalService {
  final Dio _dio = ApiService().dio;

  Future<List<Goal>> getGoals() async {
    try {
      final response = await _dio.get('api/goals/');
      // DRF often paginates results, so we look for the 'results' key.
      final results = response.data['results'] as List;
      return results.map((goal) => Goal.fromJson(goal)).toList();
    } catch (e) {
      print("Could not parse paginated results, trying to parse as a direct list. Error: $e");
      // If the above fails, try to parse it as a direct list (for non-paginated results)
      try {
        final response = await _dio.get('api/goals/');
        return (response.data as List).map((goal) => Goal.fromJson(goal)).toList();
      } catch (e2) {
        print("Failed to parse as direct list either. Error: $e2");
        return [];
      }
    }
  }

  Future<Goal> createGoal(String title, String? description, DateTime startDate, DateTime targetDate, int targetValue) async {
    try {
      final response = await _dio.post('api/goals/', data: {
        'title': title,
        'description': description,
        'start_date': startDate.toIso8601String(),
        'target_date': targetDate.toIso8601String(),
        'target_value': targetValue,
      });
      return Goal.fromJson(response.data);
    } catch (e) {
      print(e);
      throw Exception('Failed to create goal');
    }
  }

  Future<Goal> updateGoal(int id, Goal goal) async {
    try {
      final response = await _dio.put('api/goals/$id/', data: goal.toJson());
      return Goal.fromJson(response.data);
    } catch (e) {
      print(e);
      throw Exception('Failed to update goal');
    }
  }
  
  Future<Goal> updateProgress(int id, int current_value) async {
    try {
      final response = await _dio.patch('api/goals/$id/', data: {'current_value': current_value});
      return Goal.fromJson(response.data);
    } catch (e) {
      print(e);
      throw Exception('Failed to update progress');
    }
  }

  Future<bool> deleteGoal(int id) async {
    try {
      await _dio.delete('api/goals/$id/');
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }
}
