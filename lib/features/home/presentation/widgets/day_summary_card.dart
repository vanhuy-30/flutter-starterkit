import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/features/tasks/domain/entities/task.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_card.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_segmented_progress.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// How much of the day is done, and what comes next.
class DaySummaryCard extends StatelessWidget {
  final List<Task> tasks;

  const DaySummaryCard({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    // The primary color of the dark theme is too bright for a large area.
    final (background, foreground) = context.isDarkMode
        ? (colors.primaryContainer, colors.onPrimaryContainer)
        : (colors.primary, colors.onPrimary);
    final completed = tasks.where((task) => task.isDone).length;
    final next = tasks.where((task) => !task.isDone).firstOrNull;

    return AppCard(
      color: background,
      padding: const EdgeInsets.all(AppSizes.page),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            next == null
                ? context.tr('all_done')
                : context.tr(
                    'tasks_done',
                    args: ['$completed', '${tasks.length}'],
                  ),
            style: context.text.headlineMedium.tint(foreground),
          ),
          const SizedBox(height: AppSizes.md),
          AppSegmentedProgress(
            total: tasks.length,
            completed: completed,
            color: colors.tertiary,
            trackColor: foreground.withValues(alpha: 0.25),
          ),
          const SizedBox(height: AppSizes.md),
          Text(
            next == null
                ? context.tr('all_done_description')
                : context.tr(
                    'next_task',
                    args: [
                      next.title,
                      TimeOfDay.fromDateTime(next.dueAt).format(context),
                    ],
                  ),
            style: context.text.bodyMedium.tint(foreground),
          ),
        ],
      ),
    );
  }
}
