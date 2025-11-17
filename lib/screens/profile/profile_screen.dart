
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:progress_tracker_app/providers/localization_provider.dart';
import '../../providers/profile_provider.dart';
import '../../providers/goal_provider.dart';
import '../../providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(l10nProvider);
    final userProfileAsync = ref.watch(userProfileProvider);
    final goalsAsync = ref.watch(goalsProvider);

    return Scaffold(
      body: userProfileAsync.when(
        data: (user) => SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 50,
                child: Icon(Icons.person, size: 50),
              ),
              const SizedBox(height: 16),
              Text(user.firstName, style: Theme.of(context).textTheme.headlineSmall),
              Text(user.email),
              const SizedBox(height: 32),
              Text(l10n.tr('overallProgress'), style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              goalsAsync.when(
                data: (goals) {
                  if (goals.isEmpty) return Text(l10n.tr('noGoalsToTrack'));

                  // New logic: Calculate progress based on the sum of all values
                  final double totalCurrentValue = goals.fold(0.0, (sum, item) => sum + item.currentValue);
                  final double totalTargetValue = goals.fold(0.0, (sum, item) => sum + item.targetValue);
                  final double totalProgress = totalTargetValue == 0 ? 0.0 : (totalCurrentValue / totalTargetValue) * 100;

                  return SizedBox(
                    height: 200,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            sections: [
                              PieChartSectionData(
                                color: Colors.green,
                                value: totalProgress,
                                title: '', // Title is removed from here
                                radius: 60,
                              ),
                              PieChartSectionData(
                                color: Colors.grey.shade300,
                                value: 100 - totalProgress,
                                title: '',
                                radius: 50,
                              ),
                            ],
                            centerSpaceRadius: 40,
                          ),
                        ),
                        Text(
                          '${totalProgress.toStringAsFixed(1)}%',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                },
                loading: () => const CircularProgressIndicator(),
                error: (e, s) => Text(l10n.tr('couldNotLoadProgress')),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text(l10n.tr('error').replaceFirst('{error}', err.toString()))),
      ),
    );
  }
}
