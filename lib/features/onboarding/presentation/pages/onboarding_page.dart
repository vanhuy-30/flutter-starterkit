import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/features/onboarding/domain/errors/onboarding_errors.dart';
import 'package:flutter_starter_kit/features/onboarding/presentation/pages/welcome_page.dart';
import 'package:flutter_starter_kit/features/onboarding/presentation/state/onboarding_providers.dart';
import 'package:flutter_starter_kit/features/onboarding/presentation/widgets/onboarding_choice_step.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  final VoidCallback onComplete;

  const OnboardingPage({super.key, required this.onComplete});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  static const _interests = [
    'interest_user_interface',
    'interest_user_experience',
    'interest_user_research',
    'interest_ux_writing',
    'interest_user_testing',
    'interest_service_design',
    'interest_strategy',
    'interest_design_systems',
  ];

  static const _goals = [
    'goal_learn_skills',
    'goal_career_growth',
    'goal_personal_development',
    'goal_stay_updated',
    'goal_networking',
    'goal_creative_expression',
    'goal_problem_solving',
    'goal_innovation',
  ];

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

  void _nextStep() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _complete() async {
    await ref.read(onboardingNotifierProvider.notifier).completeOnboarding();
    if (mounted && ref.read(onboardingNotifierProvider).isCompleted) {
      widget.onComplete();
    }
  }

  void _showError(OnboardingError error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: context.colors.error,
        content: Text(
          context.tr(error.messageKey),
          style: TextStyle(color: context.colors.onError),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(onboardingNotifierProvider.select((state) => state.error), (
      _,
      error,
    ) {
      if (error != null) _showError(error);
    });
    final state = ref.watch(onboardingNotifierProvider);
    final notifier = ref.read(onboardingNotifierProvider.notifier);

    return PageView(
      controller: _pageController,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        WelcomePage(onNext: _nextStep),
        OnboardingChoiceStep(
          step: 1,
          titleKey: 'interests_title',
          descriptionKey: 'interests_description',
          options: _interests,
          selected: state.selectedInterests,
          onToggle: notifier.toggleInterest,
          buttonTextKey: 'next',
          onContinue: _nextStep,
        ),
        OnboardingChoiceStep(
          step: 2,
          titleKey: 'goals_title',
          descriptionKey: 'goals_description',
          options: _goals,
          selected: state.selectedGoals,
          onToggle: notifier.toggleGoal,
          buttonTextKey: 'get_started',
          onContinue: _complete,
        ),
      ],
    );
  }
}
