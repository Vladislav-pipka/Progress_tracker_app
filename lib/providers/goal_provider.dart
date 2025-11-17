import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/goal.dart';
import '../services/goal_service.dart';

part 'goal_provider.g.dart';

@riverpod
class Goals extends _$Goals {
  final GoalService _goalService = GoalService();

  @override
  Future<List<Goal>> build() async {
    // This method is called to fetch the initial list of goals.
    return _goalService.getGoals();
  }

  Future<void> addGoal(String title, String? description, DateTime startDate, DateTime targetDate, int targetValue) async {
    // Perform the API call to create the goal.
    await _goalService.createGoal(title, description, startDate, targetDate, targetValue);
    // Invalidate the provider to force a refetch of the goals list.
    ref.invalidateSelf();
    // Wait until the state is updated.
    await future;
  }

  Future<void> removeGoal(int id) async {
    await _goalService.deleteGoal(id);
    ref.invalidateSelf();
    await future;
  }

  Future<void> updateGoal(Goal goal) async {
    await _goalService.updateGoal(goal.id!, goal);
    ref.invalidateSelf();
    await future;
  }

  Future<void> updateGoalProgress(int goalId, int newProgress) async {
    await _goalService.updateProgress(goalId, newProgress);
    ref.invalidateSelf();
    await future;
  }
}