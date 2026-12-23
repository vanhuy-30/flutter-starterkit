import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/core/error/error_handler.dart';
import 'package:flutter_starter_kit/core/error/error_snack_bar.dart';
import 'package:flutter_starter_kit/features/tasks/domain/entities/task.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/state/tasks_notifier.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/widgets/task_category_style.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/widgets/task_sheet.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_tag.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_button.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_card.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_dialog.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_list_tile.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/common_widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class TaskPage extends ConsumerWidget {
  final String taskId;

  const TaskPage({super.key, required this.taskId});

  Future<void> _delete(BuildContext context, WidgetRef ref, Task task) async {
    final confirmed = await AppDialog.showConfirmation(
      context: context,
      title: context.tr('delete_task'),
      message: context.tr('delete_task_confirmation', args: [task.title]),
      confirmText: context.tr('delete'),
      isDestructive: true,
    );
    if (!confirmed || !context.mounted) return;

    final tasks = ref.read(tasksProvider.notifier);
    final deletion = showErrorOf(context, () => tasks.delete(task));
    context.canPop() ? context.pop() : context.go(Routes.home);
    await deletion;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider);
    final task = tasks.value?.where((task) => task.id == taskId).firstOrNull;

    return Scaffold(
      appBar: AppBar(
        actions: [
          if (task != null) ...[
            IconButton(
              tooltip: context.tr('edit_task'),
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => showEditTaskSheet(context, task: task),
            ),
            IconButton(
              tooltip: context.tr('delete_task'),
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: () => _delete(context, ref, task),
            ),
          ],
        ],
      ),
      body: switch (tasks) {
        _ when task != null => _TaskDetails(task: task),
        AsyncValue(isLoading: true) => const Center(
          child: CircularProgressIndicator(),
        ),
        AsyncValue(:final error?) => AppPageBody(
          children: [
            AppErrorMessage(
              message: ErrorHandler.getMessageFromError(error),
              onRetry: () => ref.invalidate(tasksProvider),
            ),
          ],
        ),
        _ => AppEmptyState(
          message: context.tr('task_not_found'),
          description: context.tr('task_not_found_description'),
        ),
      },
      bottomNavigationBar: task == null
          ? null
          : SafeArea(
              minimum: const EdgeInsets.all(AppSizes.page),
              child: AppContentWidth(
                child: AppButton(
                  text: context.tr(task.isDone ? 'mark_not_done' : 'mark_done'),
                  icon: task.isDone
                      ? Icons.undo_rounded
                      : Icons.check_circle_outline_rounded,
                  variant: task.isDone
                      ? AppButtonVariant.tonal
                      : AppButtonVariant.primary,
                  onPressed: () => showErrorOf(
                    context,
                    () => ref.read(tasksProvider.notifier).toggle(task),
                  ),
                ),
              ),
            ),
    );
  }
}

class _TaskDetails extends StatelessWidget {
  final Task task;

  const _TaskDetails({required this.task});

  @override
  Widget build(BuildContext context) {
    final locale = context.locale.toString();

    return AppPageBody(
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppTag(
            text: context.tr(task.category.labelKey),
            icon: task.category.icon,
          ),
        ),
        const SizedBox(height: AppSizes.md),
        Text(task.title, style: context.text.headlineMedium),
        if (task.note.isNotEmpty) ...[
          const SizedBox(height: AppSizes.sm),
          Text(task.note, style: context.text.bodyLarge),
        ],
        const SizedBox(height: AppSizes.lg),
        AppCard.list(
          children: [
            AppListTile(
              icon: Icons.calendar_today_rounded,
              title: context.tr('date'),
              value: DateFormat.yMMMEd(locale).format(task.dueAt),
            ),
            AppListTile(
              icon: Icons.schedule_rounded,
              title: context.tr('time'),
              value: TimeOfDay.fromDateTime(task.dueAt).format(context),
            ),
            AppListTile(
              icon: Icons.flag_outlined,
              title: context.tr('status'),
              value: context.tr(task.isDone ? 'status_done' : 'status_to_do'),
            ),
          ],
        ),
      ],
    );
  }
}
