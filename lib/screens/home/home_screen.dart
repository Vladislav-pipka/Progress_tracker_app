
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:progress_tracker_app/providers/localization_provider.dart';
import 'package:progress_tracker_app/providers/motivation_provider.dart';
import 'package:progress_tracker_app/providers/profile_provider.dart';
import '../../providers/goal_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(l10nProvider);
    final userAsync = ref.watch(userProfileProvider);
    final goalsAsync = ref.watch(goalsProvider);

    return Scaffold(
      body: goalsAsync.when(
        data: (goals) {
          final totalGoals = goals.length;
          final completedGoals = goals.where((g) => g.progressPercent >= 100).length;
          final averageProgress = totalGoals == 0 ? 0.0 : goals.fold(0.0, (sum, g) => sum + g.progressPercent) / totalGoals;

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(goalsProvider);
              ref.invalidate(motivationalQuoteProvider);
            },
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView(
                children: [
                  Text(l10n.tr('progressSummary'), style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatCard(l10n.tr('totalGoals'), '$totalGoals', context),
                      _buildStatCard(l10n.tr('completed'), '$completedGoals', context),
                      _buildStatCard(l10n.tr('avgProgress'), '${averageProgress.toStringAsFixed(1)}%', context),
                    ],
                  ),
                  const SizedBox(height: 40),
                  _buildQuoteCard(context, ref),
                  const SizedBox(height: 40),
                  Center(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.add),
                      label: Text(l10n.tr('addNewGoal')),
                      onPressed: () => context.go('/goals/new'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text(l10n.tr('couldNotLoadData').replaceFirst('{error}', e.toString()))),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(value, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 4),
            Text(title, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }

  Widget _buildQuoteCard(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(l10nProvider);
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              '"${l10n.tr('quoteContent')}"',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              '- ${l10n.tr('quoteAuthor')}',
              style: Theme.of(context).textTheme.titleSmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
