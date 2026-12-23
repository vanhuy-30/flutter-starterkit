import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/core/error/error_snack_bar.dart';
import 'package:flutter_starter_kit/features/tasks/domain/entities/task.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/state/tasks_notifier.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/widgets/task_category_style.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_list_tile.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_motion.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Row that opens the task, with a button to complete it.
class TaskTile extends ConsumerWidget {
  final Task task;

  /// Shows the day as well, for lists that mix several days.
  final bool showDate;

  const TaskTile({super.key, required this.task, this.showDate = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final time = TimeOfDay.fromDateTime(task.dueAt).format(context);
    final date = DateFormat.MMMEd(context.locale.toString()).format(task.dueAt);

    return InkWell(
      onTap: () => context.push(Routes.task(task.id)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 6, 12),
        child: Row(
          children: [
            AppIconBox(icon: task.category.icon, isMuted: task.isDone),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: context.text.bodyLarge
                        .weight(FontWeight.w500)
                        .copyWith(
                          color: task.isDone ? colors.onSurfaceVariant : null,
                          decoration: task.isDone
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                  ),
                  Text(
                    showDate ? '$date, $time' : time,
                    style: context.text.bodySmall,
                  ),
                ],
              ),
            ),
            TaskCheckButton(
              isDone: task.isDone,
              onPressed: () => showErrorOf(
                context,
                () => ref.read(tasksProvider.notifier).toggle(task),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TaskCheckButton extends StatelessWidget {
  final bool isDone;
  final VoidCallback onPressed;

  const TaskCheckButton({
    super.key,
    required this.isDone,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return IconButton(
      onPressed: onPressed,
      isSelected: isDone,
      tooltip: context.tr(isDone ? 'mark_not_done' : 'mark_done'),
      icon: AnimatedContainer(
        duration: AppMotion.of(context, AppMotion.fast),
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isDone ? colors.primary : Colors.transparent,
          border: Border.all(
            color: isDone ? colors.primary : colors.outline,
            width: 2,
          ),
        ),
        child: isDone
            ? Icon(Icons.check_rounded, size: 16, color: colors.onPrimary)
            : null,
      ),
    );
  }
}
