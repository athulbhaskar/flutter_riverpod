import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/onboarding/presentation/pages/splash_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/auth/presentation/pages/user_type_selection_page.dart';
import '../../features/auth/presentation/pages/business_login_page.dart';
import '../../features/auth/presentation/pages/business_registration_page.dart';
import '../../features/auth/presentation/pages/business_dashboard_page.dart';
import '../../features/auth/presentation/pages/influencer_login_page.dart';
import '../../features/auth/presentation/pages/influencer_registration_page.dart';
import '../../features/auth/presentation/pages/influencer_dashboard_page.dart';
import '../../features/users/presentation/pages/users_page.dart';
import '../../features/users/presentation/pages/user_detail_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashPage()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path:
            '/select-user-type', // Changed from '/' to allow Splash to be home
        builder: (context, state) => const UserTypeSelectionPage(),
      ),
      GoRoute(
        path: '/business/login',
        builder: (context, state) => const BusinessLoginPage(),
      ),
      GoRoute(
        path: '/business/register',
        builder: (context, state) => const BusinessRegistrationPage(),
      ),
      GoRoute(
        path: '/business/dashboard',
        builder: (context, state) => const BusinessDashboardPage(),
      ),
      GoRoute(
        path: '/influencer/login',
        builder: (context, state) => const InfluencerLoginPage(),
      ),
      GoRoute(
        path: '/influencer/register',
        builder: (context, state) => const InfluencerRegistrationPage(),
      ),
      GoRoute(
        path: '/influencer/dashboard',
        builder: (context, state) => const InfluencerDashboardPage(),
      ),
      GoRoute(
        path: '/users',
        builder: (context, state) => const UsersPage(),
        routes: [
          GoRoute(
            path: ':id',
            builder: (context, state) {
              final id = int.tryParse(state.pathParameters['id']!) ?? 0;
              return UserDetailPage(userId: id);
            },
          ),
        ],
      ),
    ],
  );
});
