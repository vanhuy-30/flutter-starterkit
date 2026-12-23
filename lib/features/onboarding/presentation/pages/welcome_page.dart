import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/shared/assets/images.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_button.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/text_styles.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/common_widgets.dart';
import 'package:material_ui/material_ui.dart';

class WelcomePage extends StatefulWidget {
  final VoidCallback onNext;

  const WelcomePage({super.key, required this.onNext});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  static const _pageCount = 3;

  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              itemCount: _pageCount,
              onPageChanged: (page) => setState(() => _currentPage = page),
              itemBuilder: (_, _) => Image.asset(
                placeholderImg,
                fit: BoxFit.cover,
                excludeFromSemantics: true,
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
              child: Column(
                spacing: 16,
                children: [
                  AppPageIndicator(
                    currentPage: _currentPage,
                    totalPages: _pageCount,
                  ),
                  Text(
                    context.tr('onboarding_welcome_title'),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bold(
                      fontSize: context.responsiveFontSize(20),
                    ),
                  ),
                  Text(
                    context.tr('onboarding_welcome_description'),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.normal(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  AppButton(
                    text: context.tr('next'),
                    onPressed: widget.onNext,
                    height: context.responsiveHeight(50),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
