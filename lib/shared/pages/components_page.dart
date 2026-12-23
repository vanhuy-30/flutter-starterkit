import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/shared/design_system/art/block_art.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_checkbox.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_loader/skeleton/skeleton_list_item.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_radio_button.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_rating_stars.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_slider.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_switch.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_tag.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/avatar_images/app_circular_avatar.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/badges/badge_variant.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/badges/counter_badge.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/badges/status_badge.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_button.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_icon_button.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_text_button.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/otp_input_widget.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_card.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_dialog.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_form_field.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_list_tile.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_segmented_progress.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_step_item.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_bottom_sheet.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/common_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Shows the design system in one place, to check a new brand color or font.
/// For developers, so the texts are not translated.
class ComponentsPage extends StatefulWidget {
  const ComponentsPage({super.key});

  @override
  State<ComponentsPage> createState() => _ComponentsPageState();
}

class _ComponentsPageState extends State<ComponentsPage> {
  bool _checked = true;
  int _radio = 0;
  double _slider = 0.6;
  double _rating = 3.5;
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _search = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(title: const Text('Components')),
      body: AppPageBody(
        children: [
          _Group(
            title: 'Colors',
            children: [
              Wrap(
                spacing: AppSizes.sm,
                runSpacing: AppSizes.sm,
                children: [
                  _Swatch('primary', colors.primary, colors.onPrimary),
                  _Swatch(
                    'primaryContainer',
                    colors.primaryContainer,
                    colors.onPrimaryContainer,
                  ),
                  _Swatch('surface', colors.surface, colors.onSurface),
                  _Swatch(
                    'surfaceContainerHighest',
                    colors.surfaceContainerHighest,
                    colors.onSurface,
                  ),
                  _Swatch(
                    'errorContainer',
                    colors.errorContainer,
                    colors.onErrorContainer,
                  ),
                ],
              ),
            ],
          ),
          _Group(
            title: 'Text',
            children: [
              Text('Display small', style: context.text.displaySmall),
              Text('Headline medium', style: context.text.headlineMedium),
              Text('Title large', style: context.text.titleLarge),
              Text('Body large', style: context.text.bodyLarge),
              Text('Body small', style: context.text.bodySmall),
            ],
          ),
          _Group(
            title: 'Buttons',
            children: [
              AppButton(text: 'Primary', onPressed: () {}),
              AppButton(
                text: 'Tonal',
                icon: Icons.add_rounded,
                variant: AppButtonVariant.tonal,
                onPressed: () {},
              ),
              AppButton(
                text: 'Outlined',
                variant: AppButtonVariant.outlined,
                onPressed: () {},
              ),
              AppButton(
                text: 'Destructive',
                variant: AppButtonVariant.destructive,
                onPressed: () {},
              ),
              AppButton(text: 'Loading', isLoading: true, onPressed: () {}),
              AppButton(text: 'Disabled', isDisabled: true, onPressed: () {}),
              Wrap(
                spacing: AppSizes.md,
                children: [
                  AppTextButton(label: 'Text button', onPressed: () {}),
                  AppIconButton(
                    icon: Icons.notifications_none_rounded,
                    tooltip: 'Icon button',
                    showDot: true,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
          _Group(
            title: 'Inputs',
            children: [
              AppEmailField(label: 'Email', controller: _email),
              AppPasswordField(label: 'Password', controller: _password),
              AppSearchField(controller: _search),
              const OTPInputWidget(autoFocus: false),
            ],
          ),
          _Group(
            title: 'Choices',
            children: [
              AppCheckbox(
                label: 'Checkbox',
                value: _checked,
                onChanged: (value) => setState(() => _checked = value ?? false),
              ),
              AppSwitch(
                label: 'Switch',
                value: _checked,
                onChanged: (value) => setState(() => _checked = value),
              ),
              for (var value = 0; value < 2; value++)
                AppRadioButton<int>(
                  label: 'Radio ${value + 1}',
                  value: value,
                  groupValue: _radio,
                  onChanged: (value) => setState(() => _radio = value ?? 0),
                ),
              AppSlider(
                value: _slider,
                onChanged: (value) => setState(() => _slider = value),
              ),
              AppRatingStars(
                rating: _rating,
                onRatingChanged: (value) => setState(() => _rating = value),
              ),
            ],
          ),
          _Group(
            title: 'Labels',
            children: [
              Wrap(
                spacing: AppSizes.sm,
                runSpacing: AppSizes.sm,
                children: [
                  for (final variant in BadgeVariant.values)
                    StatusBadge(label: variant.name, variant: variant),
                  const AppTag(text: 'Tag', icon: Icons.sell_outlined),
                  const AppTag(text: 'Outlined tag', outlined: true),
                  const CounterBadge(count: 120),
                ],
              ),
            ],
          ),
          _Group(
            title: 'Lists',
            children: [
              AppCard.list(
                children: [
                  AppListTile(
                    icon: Icons.person_outline_rounded,
                    title: 'With a value',
                    value: 'Value',
                    showArrow: true,
                    onTap: () {},
                  ),
                  const AppListTile(
                    leading: AppCircularAvatar(name: 'Alex', size: 40),
                    title: 'With an avatar',
                    subtitle: 'And a second line',
                  ),
                  const AppListTile(
                    icon: Icons.delete_outline_rounded,
                    title: 'Destructive',
                    isDestructive: true,
                  ),
                ],
              ),
              const SkeletonListItem(),
            ],
          ),
          _Group(
            title: 'Progress',
            children: [
              AppSegmentedProgress(
                total: 5,
                completed: 3,
                color: colors.primary,
                trackColor: colors.outlineVariant,
              ),
              const AppPageIndicator(currentPage: 1, totalPages: 4),
              const Column(
                children: [
                  AppStepItem(
                    title: 'Completed',
                    state: AppStepState.completed,
                    isFirst: true,
                  ),
                  AppStepItem(title: 'Active', state: AppStepState.active),
                  AppStepItem(title: 'Next', isLast: true),
                ],
              ),
            ],
          ),
          _Group(
            title: 'Messages',
            children: [
              AppErrorMessage(message: 'Something failed', onRetry: () {}),
              AppButton(
                text: 'Snack bar',
                variant: AppButtonVariant.outlined,
                onPressed: () => context.showSnackBar('Saved'),
              ),
              AppButton(
                text: 'Dialog',
                variant: AppButtonVariant.outlined,
                onPressed: () => AppDialog.showConfirmation(
                  context: context,
                  title: 'Title',
                  message: 'Message',
                ),
              ),
              AppButton(
                text: 'Bottom sheet',
                variant: AppButtonVariant.outlined,
                onPressed: () => showAppBottomSheet<void>(
                  context: context,
                  title: 'Title',
                  builder: (_) => const Text('Content'),
                ),
              ),
            ],
          ),
          const _Group(
            title: 'Illustrations',
            children: [
              Wrap(
                spacing: AppSizes.lg,
                runSpacing: AppSizes.lg,
                children: [
                  AppLogo(size: 80),
                  BlockArt(BlockArts.plan, width: 80),
                  BlockArt(BlockArts.focus, width: 80),
                  BlockArt(BlockArts.progress, width: 80),
                  BlockArt(BlockArts.empty, width: 80),
                  BlockArt(BlockArts.search, width: 80),
                  BlockArt(BlockArts.mail, width: 80),
                  BlockArt(BlockArts.notFound, width: 80),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Group extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _Group({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          AppSectionHeader(title: title),
          ...children,
        ],
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  final String name;
  final Color color;
  final Color textColor;

  const _Swatch(this.name, this.color, this.textColor);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: color, borderRadius: AppSizes.radiusMd),
      child: Text(name, style: context.text.labelMedium.tint(textColor)),
    );
  }
}
