import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:progress_tracker_app/models/goal.dart';
import 'package:progress_tracker_app/providers/goal_provider.dart';
import 'package:progress_tracker_app/providers/localization_provider.dart';

class GoalFormScreen extends ConsumerStatefulWidget {
  final Goal? goal;
  const GoalFormScreen({super.key, this.goal});

  @override
  ConsumerState<GoalFormScreen> createState() => _GoalFormScreenState();
}

class _GoalFormScreenState extends ConsumerState<GoalFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _targetValueController;
  DateTime? _startDate;
  DateTime? _targetDate;
  bool _isLoading = false;

  bool get _isEditing => widget.goal != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.goal?.title ?? '');
    _descriptionController = TextEditingController(text: widget.goal?.description ?? '');
    _targetValueController = TextEditingController(text: widget.goal?.targetValue.toString() ?? '');
    _startDate = widget.goal?.startDate ?? DateTime.now();
    _targetDate = widget.goal?.targetDate;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _targetValueController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: (isStartDate ? _startDate : _targetDate) ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _startDate = picked;
        } else {
          _targetDate = picked;
        }
      });
    }
  }

  Future<void> _submitForm() async {
    final l10n = ref.read(l10nProvider);
    if (_formKey.currentState!.validate() && _startDate != null && _targetDate != null) {
      setState(() => _isLoading = true);

      final title = _titleController.text;
      final description = _descriptionController.text;
      final targetValue = int.parse(_targetValueController.text);

      try {
        if (_isEditing) {
          final updatedGoal = widget.goal!.copyWith(
            title: title,
            description: description,
            startDate: _startDate!,
            targetDate: _targetDate!,
            targetValue: targetValue,
          );
          await ref.read(goalsProvider.notifier).updateGoal(updatedGoal);
        } else {
          await ref.read(goalsProvider.notifier).addGoal(title, description, _startDate!, _targetDate!, targetValue);
        }
        if (mounted) context.pop();
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.tr('failedToSaveGoal').replaceFirst('{error}', e.toString()))),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.tr('pleaseFillAllFields'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ref.watch(l10nProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? l10n.tr('editGoal') : l10n.tr('newGoal')),
        actions: [
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: Center(child: CircularProgressIndicator()),
            )
          else
            IconButton(
              icon: const Icon(Icons.check),
              onPressed: _submitForm,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(labelText: l10n.tr('title'), border: const OutlineInputBorder()),
                validator: (value) => value!.isEmpty ? l10n.tr('pleaseEnterTitle') : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(labelText: l10n.tr('description'), border: const OutlineInputBorder()),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _targetValueController,
                decoration: InputDecoration(labelText: l10n.tr('goalTargetExample'), border: const OutlineInputBorder()),
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly
                ],
                validator: (value) => value!.isEmpty ? l10n.tr('pleaseEnterTargetValue') : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      _startDate == null
                          ? l10n.tr('noDateChosen')
                          : l10n.tr('startDateDisplay').replaceFirst('{date}', DateFormat.yMMMd().format(_startDate!)),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _selectDate(context, true),
                    child: Text(l10n.tr('chooseDate')),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      _targetDate == null
                          ? l10n.tr('noDateChosen')
                          : l10n.tr('targetDateDisplay').replaceFirst('{date}', DateFormat.yMMMd().format(_targetDate!)),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _selectDate(context, false),
                    child: Text(l10n.tr('chooseDate')),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}