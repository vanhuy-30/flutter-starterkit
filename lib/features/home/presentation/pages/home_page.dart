import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/core/error/error_handler.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/features/home/presentation/widgets/day_summary_card.dart';
import 'package:flutter_starter_kit/features/home/presentation/widgets/week_strip.dart';
import 'package:flutter_starter_kit/features/notifications/presentation/state/notifications_notifier.dart';
import 'package:flutter_starter_kit/features/tasks/domain/entities/task.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/state/tasks_notifier.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/widgets/task_sheet.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/widgets/task_tile.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_loader/skeleton/skeleton_list_item.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_loader/skeleton/skeleton_loader.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/avatar_images/app_circular_avatar.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_icon_button.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_sliver_list.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/common_widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The tasks of the selected day.
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  var _day = DateUtils.dateOnly(DateTime.now());

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(tasksProvider);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showNewTaskSheet(context, day: _day),
        icon: const Icon(Icons.add_rounded),
        label: Text(context.tr('new_task')),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(tasksProvider.future),
        child: AppSliverPageBody(
          // Leaves room for the button.
          padding: const EdgeInsets.fromLTRB(
            AppSizes.page,
            12,
            AppSizes.page,
            96,
          ),
          slivers: [
            SliverList.list(
              children: [
                const _Greeting(),
                const SizedBox(height: AppSizes.lg),
                WeekStrip(
                  selected: _day,
                  onSelected: (day) => setState(() => _day = day),
                ),
                const SizedBox(height: AppSizes.md),
              ],
            ),
            ...switch (tasks) {
              AsyncValue(:final value?) => _buildDay(value),
              AsyncValue(:final error?) => [
                SliverToBoxAdapter(
                  child: AppErrorMessage(
                    message: ErrorHandler.getMessageFromError(error),
                    onRetry: () => ref.invalidate(tasksProvider),
                  ),
                ),
              ],
              _ => [
                SliverList.list(
                  children: const [
                    SkeletonLoader(
                      height: 150,
                      borderRadius: AppSizes.radiusLg,
                    ),
                    SizedBox(height: AppSizes.lg),
                    SkeletonListItem(),
                    SizedBox(height: AppSizes.lg),
                    SkeletonListItem(),
                  ],
                ),
              ],
            },
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDay(List<Task> allTasks) {
    final tasks = [
      for (final task in allTasks)
        if (DateUtils.isSameDay(task.dueAt, _day)) task,
    ];
    if (tasks.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: AppEmptyState(
            message: context.tr('day_empty'),
            description: context.tr('day_empty_description'),
          ),
        ),
      ];
    }

    final isToday = DateUtils.isSameDay(_day, DateTime.now());
    return [
      SliverList.list(
        children: [
          DaySummaryCard(tasks: tasks),
          const SizedBox(height: AppSizes.lg),
          AppSectionHeader(
            title: isToday
                ? context.tr('today')
                : DateFormat.MMMMEEEEd(context.locale.toString()).format(_day),
          ),
          const SizedBox(height: 12),
        ],
      ),
      AppSliverCardList(
        itemCount: tasks.length,
        itemBuilder: (_, index) => TaskTile(task: tasks[index]),
      ),
    ];
  }
}

class _Greeting extends ConsumerWidget {
  const _Greeting();

  static String _key(int hour) => switch (hour) {
    < 12 => 'good_morning',
    < 18 => 'good_afternoon',
    _ => 'good_evening',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    return Row(
      children: [
        AppCircularAvatar(
          name: user?.name ?? '',
          networkImageUrl: user?.avatarUrl,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(_key(DateTime.now().hour)),
                style: context.text.bodySmall,
              ),
              Text(
                user?.name ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleLarge,
              ),
            ],
          ),
        ),
        AppIconButton(
          icon: Icons.notifications_none_rounded,
          tooltip: context.tr('notifications'),
          showDot: ref.watch(hasUnreadNotificationsProvider),
          onPressed: () => context.push(Routes.notifications),
        ),
      ],
    );
  }
}
