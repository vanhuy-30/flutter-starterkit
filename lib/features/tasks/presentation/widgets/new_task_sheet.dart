import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/features/tasks/domain/entities/task.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/state/tasks_notifier.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/widgets/task_category_style.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_button.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_form_field.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_bottom_sheet.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Opens the form for a task on [day].
Future<void> showNewTaskSheet(BuildContext context, {required DateTime day}) =>
    showAppBottomSheet<void>(
      context: context,
      title: context.tr('new_task'),
      builder: (_) => _NewTaskForm(day: day),
    );

class _NewTaskForm extends ConsumerStatefulWidget {
  final DateTime day;

  const _NewTaskForm({required this.day});

  @override
  ConsumerState<_NewTaskForm> createState() => _NewTaskFormState();
}

class _NewTaskFormState extends ConsumerState<_NewTaskForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();
  var _category = TaskCategory.values.first;
  late var _day = widget.day;
  var _time = const TimeOfDay(hour: 9, minute: 0);

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDay() async {
    final today = DateTime.now();
    final day = await showDatePicker(
      context: context,
      initialDate: _day,
      firstDate: DateTime(today.year - 1),
      lastDate: DateTime(today.year + 5),
    );
    if (day != null && mounted) setState(() => _day = day);
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(context: context, initialTime: _time);
    if (time != null && mounted) setState(() => _time = time);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    await ref
        .read(tasksProvider.notifier)
        .save(
          Task(
            id: 'task_${DateTime.now().microsecondsSinceEpoch}',
            title: _titleController.text.trim(),
            note: _noteController.text.trim(),
            category: _category,
            dueAt: DateTime(
              _day.year,
              _day.month,
              _day.day,
              _time.hour,
              _time.minute,
            ),
          ),
        );
    if (!mounted) return;
    context.showSnackBar(context.tr('task_added'));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.locale.toString();

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSizes.md,
        children: [
          AppFormField(
            label: context.tr('task_title'),
            hintText: context.tr('task_title_hint'),
            controller: _titleController,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.next,
            validator: (value) => value == null || value.trim().isEmpty
                ? context.tr('task_title_required')
                : null,
          ),
          AppFormField(
            label: context.tr('task_note'),
            hintText: context.tr('task_note_hint'),
            controller: _noteController,
            textCapitalization: TextCapitalization.sentences,
            keyboardType: TextInputType.multiline,
            minLines: 2,
            maxLines: 4,
          ),
          Text(context.tr('category'), style: context.text.titleSmall),
          Wrap(
            spacing: AppSizes.sm,
            runSpacing: AppSizes.xs,
            children: [
              for (final category in TaskCategory.values)
                ChoiceChip(
                  showCheckmark: false,
                  avatar: Icon(category.icon),
                  label: Text(context.tr(category.labelKey)),
                  selected: category == _category,
                  onSelected: (_) => setState(() => _category = category),
                ),
            ],
          ),
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: AppButton(
                  text: DateFormat.MMMEd(locale).format(_day),
                  icon: Icons.calendar_today_rounded,
                  variant: AppButtonVariant.outlined,
                  onPressed: _pickDay,
                ),
              ),
              Expanded(
                child: AppButton(
                  text: _time.format(context),
                  icon: Icons.schedule_rounded,
                  variant: AppButtonVariant.outlined,
                  onPressed: _pickTime,
                ),
              ),
            ],
          ),
          AppButton(text: context.tr('add_task'), onPressed: _save),
        ],
      ),
    );
  }
}
