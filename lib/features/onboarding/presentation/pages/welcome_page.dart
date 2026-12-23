import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/shared/design_system/art/block_art.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_button.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_text_button.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_motion.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/common_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Introduces the app in a few slides.
class WelcomePage extends StatefulWidget {
  final VoidCallback onNext;

  const WelcomePage({super.key, required this.onNext});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  static const _slides = [
    (BlockArts.plan, 'welcome_plan_title', 'welcome_plan_description'),
    (BlockArts.focus, 'welcome_focus_title', 'welcome_focus_description'),
    (
      BlockArts.progress,
      'welcome_progress_title',
      'welcome_progress_description',
    ),
  ];

  final _controller = PageController();
  int _current = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_current == _slides.length - 1) return widget.onNext();

    final duration = AppMotion.of(context, AppMotion.medium);
    if (duration == Duration.zero) {
      _controller.jumpToPage(_current + 1);
    } else {
      _controller.nextPage(duration: duration, curve: AppMotion.curve);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 12, 0),
              child: Row(
                children: [
                  const AppLogo(size: 32),
                  const Spacer(),
                  AppTextButton(
                    label: context.tr('skip'),
                    onPressed: widget.onNext,
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (page) => setState(() => _current = page),
                children: [
                  for (final (art, title, description) in _slides)
                    _Slide(
                      art: art,
                      title: context.tr(title),
                      description: context.tr(description),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSizes.page),
              child: AppContentWidth(
                child: Row(
                  children: [
                    AppPageIndicator(
                      currentPage: _current,
                      totalPages: _slides.length,
                    ),
                    const Spacer(),
                    AppButton(
                      text: context.tr('next'),
                      onPressed: _next,
                      expanded: false,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final List<String> art;
  final String title;
  final String description;

  const _Slide({
    required this.art,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: AppContentWidth(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.page),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: (constraints.maxHeight * 0.6).clamp(200, 420),
                    child: Center(
                      child: BlockArt(
                        art,
                        width: (constraints.maxHeight * 0.45).clamp(160, 280),
                      ),
                    ),
                  ),
                  Text(title, style: context.text.displaySmall),
                  const SizedBox(height: 12),
                  Text(
                    description,
                    style: context.text.bodyLarge.tint(
                      context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
