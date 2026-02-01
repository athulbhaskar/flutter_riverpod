import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/onboarding_repository.dart';

final onboardingRepositoryProvider = Provider<OnboardingRepository>((ref) {
  return OnboardingRepository();
});

final onboardingStateProvider =
    StateNotifierProvider<OnboardingNotifier, AsyncValue<bool>>((ref) {
      return OnboardingNotifier(ref.watch(onboardingRepositoryProvider));
    });

class OnboardingNotifier extends StateNotifier<AsyncValue<bool>> {
  final OnboardingRepository _repository;

  OnboardingNotifier(this._repository) : super(const AsyncValue.loading()) {
    checkOnboardingStatus();
  }

  Future<void> checkOnboardingStatus() async {
    try {
      final isComplete = await _repository.isOnboardingCompleted();
      state = AsyncValue.data(isComplete);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> completeOnboarding() async {
    try {
      await _repository.setOnboardingCompleted();
      state = const AsyncValue.data(true);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
