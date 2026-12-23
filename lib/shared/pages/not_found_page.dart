import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/shared/design_system/art/block_art.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/common_widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Shows the back button when there is a page to return to.
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: AppEmptyState(
            art: BlockArts.notFound,
            message: context.tr('page_not_found'),
            description: context.tr('page_not_found_description'),
            actionText: context.tr('back_to_home'),
            onAction: () => context.go(Routes.home),
          ),
        ),
      ),
    );
  }
}
