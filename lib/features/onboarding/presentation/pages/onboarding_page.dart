import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/features/onboarding/domain/errors/onboarding_errors.dart';
import 'package:flutter_starter_kit/features/onboarding/presentation/pages/welcome_page.dart';
import 'package:flutter_starter_kit/features/onboarding/presentation/state/onboarding_providers.dart';
import 'package:flutter_starter_kit/features/onboarding/presentation/widgets/onboarding_choice_step.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_motion.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  final VoidCallback onComplete;

  const OnboardingPage({super.key, required this.onComplete});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  static const _interests = {
    'interest_work': Icons.work_outline_rounded,
    'interest_study': Icons.menu_book_rounded,
    'interest_health': Icons.favorite_outline_rounded,
    'interest_home': Icons.home_outlined,
    'interest_money': Icons.savings_outlined,
    'interest_hobbies': Icons.palette_outlined,
  };

  static const _goals = {
    'goal_organized': Icons.checklist_rounded,
    'goal_save_time': Icons.schedule_rounded,
    'goal_habits': Icons.repeat_rounded,
    'goal_focus': Icons.center_focus_strong_rounded,
    'goal_balance': Icons.self_improvement_rounded,
  };

  final _pageController = PageController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(onboardingNotifierProvider.notifier).initialize();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goTo(int page) {
    final duration = AppMotion.of(context, AppMotion.medium);
    if (duration == Duration.zero) return _pageController.jumpToPage(page);
    _pageController.animateToPage(
      page,
      duration: duration,
      curve: AppMotion.curve,
    );
  }

  Future<void> _complete() async {
    await ref.read(onboardingNotifierProvider.notifier).completeOnboarding();
    if (mounted && ref.read(onboardingNotifierProvider).isCompleted) {
      widget.onComplete();
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(onboardingNotifierProvider.select((state) => state.error), (
      _,
      error,
    ) {
      if (error != null) context.showSnackBar(context.tr(error.messageKey));
    });
    final state = ref.watch(onboardingNotifierProvider);
    final notifier = ref.read(onboardingNotifierProvider.notifier);

    return PageView(
      controller: _pageController,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        WelcomePage(onNext: () => _goTo(1)),
        OnboardingChoiceStep(
          step: 1,
          titleKey: 'interests_title',
          descriptionKey: 'interests_description',
          options: _interests,
          selected: state.selectedInterests,
          onToggle: notifier.toggleInterest,
          buttonTextKey: 'next',
          onContinue: () => _goTo(2),
          onBack: () => _goTo(0),
        ),
        OnboardingChoiceStep(
          step: 2,
          titleKey: 'goals_title',
          descriptionKey: 'goals_description',
          options: _goals,
          selected: state.selectedGoals,
          onToggle: notifier.toggleGoal,
          buttonTextKey: 'get_started',
          isLoading: state.isCompleting,
          onContinue: _complete,
          onBack: () => _goTo(1),
        ),
      ],
    );
  }
}
