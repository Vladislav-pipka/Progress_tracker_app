import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:progress_tracker_app/providers/goal_provider.dart';
import 'package:progress_tracker_app/providers/localization_provider.dart';

class GoalsListScreen extends ConsumerWidget {
  const GoalsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(l10nProvider);
    final goalsAsyncValue = ref.watch(goalsProvider);

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(goalsProvider.future),
        child: goalsAsyncValue.when(
          data: (goals) {
            if (goals.isEmpty) {
              return Center(
                child: Text(
                  l10n.tr('noGoalsYet'),
                  style: const TextStyle(fontSize: 18),
                ),
              );
            }
            return ListView.builder(
              itemCount: goals.length,
              itemBuilder: (context, index) {
                final goal = goals[index];
                final progress = goal.progressPercent / 100.0;

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(goal.title),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LinearProgressIndicator(
                            value: progress,
                            minHeight: 6,
                            borderRadius: BorderRadius.circular(3),
                          ),
                          const SizedBox(height: 4),
                          Text('${goal.currentValue} / ${goal.targetValue}'),
                        ],
                      ),
                    ),
                    onTap: () => context.go('/goals/details/${goal.id}', extra: goal),
                  ),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                l10n.tr('failedToLoadGoals').replaceFirst('{error}', err.toString()),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/goals/new'),
        child: const Icon(Icons.add),
      ),
    );
  }
}

