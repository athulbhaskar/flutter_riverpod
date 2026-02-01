// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Business & Influencer Platform';

  @override
  String get welcomeMessage => 'Welcome back!';

  @override
  String get notifications => 'Notifications';

  @override
  String get settings => 'Settings';

  @override
  String get home => 'Home';

  @override
  String get profile => 'Profile';

  @override
  String get connectHub => 'ConnectHub';

  @override
  String get platformSubtitle => 'Business & Influencer Platform';

  @override
  String get joinPlatform => 'Join Our Platform';

  @override
  String get joinPlatformDesc =>
      'Connect businesses with talented influencers and grow together';

  @override
  String get chooseAccountType => 'Choose your account type';

  @override
  String get businessAccount => 'Business Account';

  @override
  String get businessAccountDesc =>
      'For companies looking to collaborate with influencers';

  @override
  String get influencerAccount => 'Influencer Account';

  @override
  String get influencerAccountDesc =>
      'For content creators and social media influencers';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get businessLogin => 'Business Login';

  @override
  String get influencerLogin => 'Influencer Login';

  @override
  String loginFailed(Object error) {
    return 'Login failed: $error';
  }

  @override
  String get emailRequired => 'Email is required';

  @override
  String get emailInvalid => 'Enter a valid email address';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get businessEmail => 'Business Email';

  @override
  String get password => 'Password';

  @override
  String get loginToDashboard => 'Login to Business Dashboard';

  @override
  String get demoCredentials => 'Demo Business Credentials';

  @override
  String get businessDashboard => 'Business Manager Dashboard';

  @override
  String get influencerDashboard => 'Influencer Dashboard';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirmation => 'Are you sure you want to logout?';

  @override
  String get cancel => 'Cancel';

  @override
  String comingSoon(Object feature) {
    return '$feature - Coming Soon!';
  }

  @override
  String get activeCampaigns => 'Active Campaigns';

  @override
  String get totalInfluencers => 'Total Influencers';

  @override
  String get thisMonth => 'This Month';

  @override
  String get activeProjects => 'Active Projects';

  @override
  String get totalEarnings => 'Total Earnings';

  @override
  String get followers => 'Followers';

  @override
  String get campaignManagement => 'Campaign Management';

  @override
  String get campaignManagementDesc => 'Create & manage campaigns';

  @override
  String get findInfluencers => 'Find Influencers';

  @override
  String get findInfluencersDesc => 'Browse available influencers';

  @override
  String get analyticsReports => 'Analytics & Reports';

  @override
  String get analyticsReportsDesc => 'View performance metrics';

  @override
  String get budgetManagement => 'Budget Management';

  @override
  String get budgetManagementDesc => 'Track spending & ROI';

  @override
  String get contentReview => 'Content Review';

  @override
  String get contentReviewDesc => 'Approve influencer content';

  @override
  String get businessSettings => 'Business Settings';

  @override
  String get businessSettingsDesc => 'Manage account & preferences';

  @override
  String get myCampaigns => 'My Campaigns';

  @override
  String get myCampaignsDesc => 'View active & completed projects';

  @override
  String get contentLibrary => 'Content Library';

  @override
  String get contentLibraryDesc => 'Manage your content portfolio';

  @override
  String get earningsPayments => 'Earnings & Payments';

  @override
  String get earningsPaymentsDesc => 'Track income & payment history';

  @override
  String get performanceAnalytics => 'Performance Analytics';

  @override
  String get performanceAnalyticsDesc => 'View engagement metrics';

  @override
  String get brandCollaborations => 'Brand Collaborations';

  @override
  String get brandCollaborationsDesc => 'Find new partnership opportunities';

  @override
  String get profileSettings => 'Profile Settings';

  @override
  String get profileSettingsDesc => 'Update profile & preferences';

  @override
  String get users => 'Users';

  @override
  String get searchUsers => 'Search users...';

  @override
  String usersFound(Object count, Object query, Object suffix) {
    return 'Found $count result$suffix for \"$query\"';
  }

  @override
  String noUsersFound(Object query) {
    return 'No users found for \"$query\"';
  }

  @override
  String get noUsersAvailable => 'No users available';

  @override
  String get clearSearch => 'Clear Search';

  @override
  String get userDetails => 'User Details';

  @override
  String get email => 'Email';

  @override
  String get phone => 'Phone';

  @override
  String get retry => 'Retry';

  @override
  String get checkConnection => 'Check your internet connection and try again';

  @override
  String serverError(Object message) {
    return 'Server Error: $message';
  }

  @override
  String networkError(Object message) {
    return 'Network Error: $message';
  }

  @override
  String get unknownError => 'An unexpected error occurred';
}
