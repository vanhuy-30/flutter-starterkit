import 'package:flutter_starter_kit/features/onboarding/domain/repositories/onboarding_repository.dart';

class SaveGoalsUseCase {
  final OnboardingRepository _repository;

  SaveGoalsUseCase(this._repository);

  Future<void> execute(Set<String> goals) async {
    await _repository.saveSelectedGoals(goals);
  }
}
