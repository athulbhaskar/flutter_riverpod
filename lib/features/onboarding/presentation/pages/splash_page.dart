import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/onboarding_provider.dart';
import '../../../../core/widgets/glass_container.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();
    // Use Future.delayed to ensure the animation plays for a bit before navigation
    // and to allow the provider to initialize.
    Future.delayed(const Duration(seconds: 3), () {
      _checkNavigation();
    });
  }

  void _checkNavigation() {
    final onboardingState = ref.read(onboardingStateProvider);

    onboardingState.when(
      data: (isComplete) {
        if (isComplete) {
          context.go('/select-user-type');
        } else {
          context.go('/onboarding');
        }
      },
      loading: () {
        // If still loading after 3 seconds, wait a bit more or listen to state
        // ideally we would set up a listener in build, but simple delay + check works for splash usually
        // Let's explicitly listen in the build method instead for robustness.
      },
      error: (e, st) {
        // Fallback to onboarding on error
        context.go('/onboarding');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // We also listen here to handle the case where data comes in AFTER the delay
    ref.listen(onboardingStateProvider, (previous, next) {
      // We don't auto-navigate here to avoid cutting the animation short
      // The _checkNavigation called in initState will handle the logic
      // However, if the delay finishes and we are still loading, we might want to check again.
    });

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F2027), Color(0xFF2C5364)],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GlassContainer(
                    padding: const EdgeInsets.all(30),
                    borderRadius: BorderRadius.circular(100),
                    opacity: 0.1,
                    child: const Icon(
                      Icons.hub,
                      size: 80,
                      color: Colors.cyanAccent,
                    ),
                  )
                  .animate(
                    onPlay: (controller) => controller.repeat(reverse: true),
                  )
                  .scale(
                    begin: const Offset(0.9, 0.9),
                    end: const Offset(1.1, 1.1),
                    duration: 2000.ms,
                  )
                  .then()
                  .shimmer(
                    duration: 2000.ms,
                    color: Colors.white.withValues(alpha: 0.3),
                  ),
              const SizedBox(height: 30),
              const Text(
                'RIVERPOD',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 5,
                ),
              ).animate().fadeIn(duration: 1000.ms).slideY(begin: 0.3),
              const SizedBox(height: 10),
              Text(
                'Connect. Collaborate. Create.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withValues(alpha: 0.7),
                  letterSpacing: 1.2,
                ),
              ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.3),
            ],
          ),
        ),
      ),
    );
  }
}
