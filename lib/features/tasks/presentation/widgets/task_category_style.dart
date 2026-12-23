import 'package:flutter_starter_kit/features/tasks/domain/entities/task.dart';
import 'package:material_ui/material_ui.dart';

extension TaskCategoryStyle on TaskCategory {
  /// Translation key of the name.
  String get labelKey => switch (this) {
    TaskCategory.work => 'category_work',
    TaskCategory.personal => 'category_personal',
    TaskCategory.health => 'category_health',
    TaskCategory.study => 'category_study',
  };

  IconData get icon => switch (this) {
    TaskCategory.work => Icons.work_outline_rounded,
    TaskCategory.personal => Icons.home_outlined,
    TaskCategory.health => Icons.favorite_outline_rounded,
    TaskCategory.study => Icons.menu_book_rounded,
  };
}
