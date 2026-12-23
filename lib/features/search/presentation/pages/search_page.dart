import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/error/error_handler.dart';
import 'package:flutter_starter_kit/features/tasks/domain/entities/task.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/state/tasks_notifier.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/widgets/task_category_style.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/widgets/task_tile.dart';
import 'package:flutter_starter_kit/shared/design_system/art/block_art.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_form_field.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_sliver_list.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/common_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Finds tasks of any day by text and category.
class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final _controller = TextEditingController();
  TaskCategory? _category;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool _matches(Task task) {
    final query = _controller.text.trim().toLowerCase();
    return (_category == null || task.category == _category) &&
        '${task.title} ${task.note}'.toLowerCase().contains(query);
  }

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(tasksProvider);

    return Scaffold(
      body: AppSliverPageBody(
        padding: const EdgeInsets.all(AppSizes.page),
        slivers: [
          SliverList.list(
            children: [
              Text(context.tr('search'), style: context.text.headlineMedium),
              const SizedBox(height: AppSizes.md),
              AppSearchField(
                controller: _controller,
                hintText: context.tr('search_tasks_hint'),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: AppSizes.sm,
                children: [
                  for (final category in TaskCategory.values)
                    FilterChip(
                      showCheckmark: false,
                      avatar: Icon(category.icon),
                      label: Text(context.tr(category.labelKey)),
                      selected: category == _category,
                      onSelected: (selected) => setState(
                        () => _category = selected ? category : null,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSizes.md),
            ],
          ),
          switch (tasks) {
            AsyncValue(:final value?) => _buildResults(
              value.where(_matches).toList(),
            ),
            AsyncValue(:final error?) => SliverToBoxAdapter(
              child: AppErrorMessage(
                message: ErrorHandler.getMessageFromError(error),
                onRetry: () => ref.invalidate(tasksProvider),
              ),
            ),
            _ => const SliverToBoxAdapter(
              child: Center(child: CircularProgressIndicator()),
            ),
          },
        ],
      ),
    );
  }

  Widget _buildResults(List<Task> tasks) {
    if (tasks.isEmpty) {
      return SliverToBoxAdapter(
        child: AppEmptyState(
          art: BlockArts.search,
          message: context.tr('search_empty'),
          description: context.tr('search_empty_description'),
        ),
      );
    }
    return AppSliverCardList(
      itemCount: tasks.length,
      itemBuilder: (_, index) => TaskTile(task: tasks[index], showDate: true),
    );
  }
}
