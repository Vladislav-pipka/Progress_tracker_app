import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:progress_tracker_app/models/goal.dart';
import 'package:progress_tracker_app/providers/goal_provider.dart';
import 'package:progress_tracker_app/providers/localization_provider.dart';

class GoalDetailsScreen extends ConsumerStatefulWidget {
  final Goal goal;
  const GoalDetailsScreen({super.key, required this.goal});

  @override
  ConsumerState<GoalDetailsScreen> createState() => _GoalDetailsScreenState();
}

class _GoalDetailsScreenState extends ConsumerState<GoalDetailsScreen> {
  late double _currentProgress;
  bool _isDeleting = false;
  bool _isSavingProgress = false;

  @override
  void initState() {
    super.initState();
    _currentProgress = widget.goal.currentValue.toDouble();
  }

  Future<void> _deleteGoal() async {
    setState(() => _isDeleting = true);
    final l10n = ref.read(l10nProvider);
    try {
      await ref.read(goalsProvider.notifier).removeGoal(widget.goal.id!);
      if (mounted) {
        context.pop(); // Go back from details screen
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.tr('goalDeleted'))),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.tr('failedToDeleteGoal').replaceFirst('{error}', e.toString()))),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isDeleting = false);
      }
    }
  }

  void _showDeleteConfirmationDialog() {
    final l10n = ref.read(l10nProvider);
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(l10n.tr('deleteGoal')),
          content: Text(l10n.tr('deleteGoalConfirmation')),
          actions: <Widget>[
            TextButton(
              child: Text(l10n.tr('cancel')),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Text(l10n.tr('delete'), style: const TextStyle(color: Colors.red)),
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                _deleteGoal();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _saveProgress() async {
    setState(() => _isSavingProgress = true);
    final l10n = ref.read(l10nProvider);
    try {
      await ref.read(goalsProvider.notifier).updateGoalProgress(widget.goal.id!, _currentProgress.toInt());
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.tr('progressUpdated'))),
        );
        context.pop(); // Go back to the list
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.tr('failedToUpdateProgress').replaceFirst('{error}', e.toString()))),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSavingProgress = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ref.watch(l10nProvider);
    final goal = widget.goal;
    final formattedDate = DateFormat.yMMMd().format(goal.targetDate);

    return Scaffold(
      appBar: AppBar(
        title: Text(goal.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _isDeleting || _isSavingProgress ? null : () => context.go('/goals/edit/${goal.id}', extra: goal),
          ),
          if (_isDeleting)
            const Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: Center(child: CircularProgressIndicator()),
            )
          else
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: _isSavingProgress ? null : _showDeleteConfirmationDialog,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              goal.description ?? '',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            _buildInfoRow(context, Icons.flag_outlined, l10n.tr('targetDate'), formattedDate),
            const SizedBox(height: 16),
            _buildInfoRow(context, Icons.track_changes, l10n.tr('goalTarget'), goal.targetValue.toString()),
            const SizedBox(height: 32),
            Text(
              l10n.tr('updateProgress'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Text(
              _currentProgress.toInt().toString(),
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            Slider(
              value: _currentProgress,
              min: 0,
              max: goal.targetValue.toDouble(),
              divisions: goal.targetValue > 0 ? goal.targetValue : null,
              label: _currentProgress.round().toString(),
              onChanged: _isSavingProgress ? null : (double value) {
                setState(() {
                  _currentProgress = value;
                });
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      floatingActionButton: _isSavingProgress
          ? const FloatingActionButton(onPressed: null, child: CircularProgressIndicator())
          : FloatingActionButton(
              onPressed: _saveProgress,
              child: const Icon(Icons.check),
            ),
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 16),
        Text('$label:', style: Theme.of(context).textTheme.titleMedium),
        const Spacer(),
        Text(value, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
