abstract class OnboardingRepository {
  Future<bool> isOnboardingCompleted();
  Future<void> setOnboardingCompleted(bool completed);
  Future<void> saveSelectedInterests(Set<String> interests);
  Future<Set<String>> getSavedInterests();
  Future<void> saveSelectedGoals(Set<String> goals);
  Future<Set<String>> getSavedGoals();
}
