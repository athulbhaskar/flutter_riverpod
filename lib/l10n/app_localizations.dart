import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Business & Influencer Platform'**
  String get appTitle;

  /// No description provided for @welcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Welcome back!'**
  String get welcomeMessage;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @connectHub.
  ///
  /// In en, this message translates to:
  /// **'ConnectHub'**
  String get connectHub;

  /// No description provided for @platformSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Business & Influencer Platform'**
  String get platformSubtitle;

  /// No description provided for @joinPlatform.
  ///
  /// In en, this message translates to:
  /// **'Join Our Platform'**
  String get joinPlatform;

  /// No description provided for @joinPlatformDesc.
  ///
  /// In en, this message translates to:
  /// **'Connect businesses with talented influencers and grow together'**
  String get joinPlatformDesc;

  /// No description provided for @chooseAccountType.
  ///
  /// In en, this message translates to:
  /// **'Choose your account type'**
  String get chooseAccountType;

  /// No description provided for @businessAccount.
  ///
  /// In en, this message translates to:
  /// **'Business Account'**
  String get businessAccount;

  /// No description provided for @businessAccountDesc.
  ///
  /// In en, this message translates to:
  /// **'For companies looking to collaborate with influencers'**
  String get businessAccountDesc;

  /// No description provided for @influencerAccount.
  ///
  /// In en, this message translates to:
  /// **'Influencer Account'**
  String get influencerAccount;

  /// No description provided for @influencerAccountDesc.
  ///
  /// In en, this message translates to:
  /// **'For content creators and social media influencers'**
  String get influencerAccountDesc;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @businessLogin.
  ///
  /// In en, this message translates to:
  /// **'Business Login'**
  String get businessLogin;

  /// No description provided for @influencerLogin.
  ///
  /// In en, this message translates to:
  /// **'Influencer Login'**
  String get influencerLogin;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed: {error}'**
  String loginFailed(Object error);

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get emailInvalid;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @businessEmail.
  ///
  /// In en, this message translates to:
  /// **'Business Email'**
  String get businessEmail;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @loginToDashboard.
  ///
  /// In en, this message translates to:
  /// **'Login to Business Dashboard'**
  String get loginToDashboard;

  /// No description provided for @demoCredentials.
  ///
  /// In en, this message translates to:
  /// **'Demo Business Credentials'**
  String get demoCredentials;

  /// No description provided for @businessDashboard.
  ///
  /// In en, this message translates to:
  /// **'Business Manager Dashboard'**
  String get businessDashboard;

  /// No description provided for @influencerDashboard.
  ///
  /// In en, this message translates to:
  /// **'Influencer Dashboard'**
  String get influencerDashboard;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirmation;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'{feature} - Coming Soon!'**
  String comingSoon(Object feature);

  /// No description provided for @activeCampaigns.
  ///
  /// In en, this message translates to:
  /// **'Active Campaigns'**
  String get activeCampaigns;

  /// No description provided for @totalInfluencers.
  ///
  /// In en, this message translates to:
  /// **'Total Influencers'**
  String get totalInfluencers;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @activeProjects.
  ///
  /// In en, this message translates to:
  /// **'Active Projects'**
  String get activeProjects;

  /// No description provided for @totalEarnings.
  ///
  /// In en, this message translates to:
  /// **'Total Earnings'**
  String get totalEarnings;

  /// No description provided for @followers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get followers;

  /// No description provided for @campaignManagement.
  ///
  /// In en, this message translates to:
  /// **'Campaign Management'**
  String get campaignManagement;

  /// No description provided for @campaignManagementDesc.
  ///
  /// In en, this message translates to:
  /// **'Create & manage campaigns'**
  String get campaignManagementDesc;

  /// No description provided for @findInfluencers.
  ///
  /// In en, this message translates to:
  /// **'Find Influencers'**
  String get findInfluencers;

  /// No description provided for @findInfluencersDesc.
  ///
  /// In en, this message translates to:
  /// **'Browse available influencers'**
  String get findInfluencersDesc;

  /// No description provided for @analyticsReports.
  ///
  /// In en, this message translates to:
  /// **'Analytics & Reports'**
  String get analyticsReports;

  /// No description provided for @analyticsReportsDesc.
  ///
  /// In en, this message translates to:
  /// **'View performance metrics'**
  String get analyticsReportsDesc;

  /// No description provided for @budgetManagement.
  ///
  /// In en, this message translates to:
  /// **'Budget Management'**
  String get budgetManagement;

  /// No description provided for @budgetManagementDesc.
  ///
  /// In en, this message translates to:
  /// **'Track spending & ROI'**
  String get budgetManagementDesc;

  /// No description provided for @contentReview.
  ///
  /// In en, this message translates to:
  /// **'Content Review'**
  String get contentReview;

  /// No description provided for @contentReviewDesc.
  ///
  /// In en, this message translates to:
  /// **'Approve influencer content'**
  String get contentReviewDesc;

  /// No description provided for @businessSettings.
  ///
  /// In en, this message translates to:
  /// **'Business Settings'**
  String get businessSettings;

  /// No description provided for @businessSettingsDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage account & preferences'**
  String get businessSettingsDesc;

  /// No description provided for @myCampaigns.
  ///
  /// In en, this message translates to:
  /// **'My Campaigns'**
  String get myCampaigns;

  /// No description provided for @myCampaignsDesc.
  ///
  /// In en, this message translates to:
  /// **'View active & completed projects'**
  String get myCampaignsDesc;

  /// No description provided for @contentLibrary.
  ///
  /// In en, this message translates to:
  /// **'Content Library'**
  String get contentLibrary;

  /// No description provided for @contentLibraryDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage your content portfolio'**
  String get contentLibraryDesc;

  /// No description provided for @earningsPayments.
  ///
  /// In en, this message translates to:
  /// **'Earnings & Payments'**
  String get earningsPayments;

  /// No description provided for @earningsPaymentsDesc.
  ///
  /// In en, this message translates to:
  /// **'Track income & payment history'**
  String get earningsPaymentsDesc;

  /// No description provided for @performanceAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Performance Analytics'**
  String get performanceAnalytics;

  /// No description provided for @performanceAnalyticsDesc.
  ///
  /// In en, this message translates to:
  /// **'View engagement metrics'**
  String get performanceAnalyticsDesc;

  /// No description provided for @brandCollaborations.
  ///
  /// In en, this message translates to:
  /// **'Brand Collaborations'**
  String get brandCollaborations;

  /// No description provided for @brandCollaborationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Find new partnership opportunities'**
  String get brandCollaborationsDesc;

  /// No description provided for @profileSettings.
  ///
  /// In en, this message translates to:
  /// **'Profile Settings'**
  String get profileSettings;

  /// No description provided for @profileSettingsDesc.
  ///
  /// In en, this message translates to:
  /// **'Update profile & preferences'**
  String get profileSettingsDesc;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @searchUsers.
  ///
  /// In en, this message translates to:
  /// **'Search users...'**
  String get searchUsers;

  /// No description provided for @usersFound.
  ///
  /// In en, this message translates to:
  /// **'Found {count} result{suffix} for \"{query}\"'**
  String usersFound(Object count, Object query, Object suffix);

  /// No description provided for @noUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No users found for \"{query}\"'**
  String noUsersFound(Object query);

  /// No description provided for @noUsersAvailable.
  ///
  /// In en, this message translates to:
  /// **'No users available'**
  String get noUsersAvailable;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear Search'**
  String get clearSearch;

  /// No description provided for @userDetails.
  ///
  /// In en, this message translates to:
  /// **'User Details'**
  String get userDetails;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @checkConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again'**
  String get checkConnection;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server Error: {message}'**
  String serverError(Object message);

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'Network Error: {message}'**
  String networkError(Object message);

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred'**
  String get unknownError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
