import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Solid Waste Collection VLTS'**
  String get appTitle;

  /// No description provided for @vltsOnline.
  ///
  /// In en, this message translates to:
  /// **'VLTS ONLINE'**
  String get vltsOnline;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @loginToYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Login to your account'**
  String get loginToYourAccount;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter email'**
  String get enterEmail;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get enterPassword;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMe;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordPrompt.
  ///
  /// In en, this message translates to:
  /// **'Please contact your Fleet Supervisor or Administrator to reset your password.'**
  String get forgotPasswordPrompt;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @loginSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Login successfully'**
  String get loginSuccessfully;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @signUpToGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Sign up to get started'**
  String get signUpToGetStarted;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @enterFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter full name'**
  String get enterFullName;

  /// No description provided for @enterYourFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get enterYourFullName;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @enterConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get enterConfirmPassword;

  /// No description provided for @enterYourConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get enterYourConfirmPassword;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @signUpSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account created successfully'**
  String get signUpSuccessfully;

  /// No description provided for @departmentName.
  ///
  /// In en, this message translates to:
  /// **'Urban Development & Housing Department'**
  String get departmentName;

  /// No description provided for @footerTagline.
  ///
  /// In en, this message translates to:
  /// **'Fleet Tracking & Route Monitoring • v1.0.4'**
  String get footerTagline;

  /// No description provided for @switchToLightMode.
  ///
  /// In en, this message translates to:
  /// **'Switch to Light Mode'**
  String get switchToLightMode;

  /// No description provided for @switchToDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Switch to Dark Mode'**
  String get switchToDarkMode;

  /// No description provided for @profileClicked.
  ///
  /// In en, this message translates to:
  /// **'Profile clicked'**
  String get profileClicked;

  /// No description provided for @notificationsClicked.
  ///
  /// In en, this message translates to:
  /// **'Notifications clicked'**
  String get notificationsClicked;

  /// No description provided for @homeScreen.
  ///
  /// In en, this message translates to:
  /// **'Home Screen'**
  String get homeScreen;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @overviewTitle1.
  ///
  /// In en, this message translates to:
  /// **'Door-to-Door Waste Collection and Monitoring System'**
  String get overviewTitle1;

  /// No description provided for @overviewDesc1.
  ///
  /// In en, this message translates to:
  /// **'A smart system designed to manage, monitor, and track door-to-door waste collection activities efficiently, ensuring cleaner surroundings and better waste management.'**
  String get overviewDesc1;

  /// No description provided for @overviewTitle2.
  ///
  /// In en, this message translates to:
  /// **'SBM Waste Collection Management System'**
  String get overviewTitle2;

  /// No description provided for @overviewDesc2.
  ///
  /// In en, this message translates to:
  /// **'An integrated waste collection management system that helps monitor collection activities, manage operations, and support the vision of a clean and sustainable India under the Swachh Bharat Mission (SBM).'**
  String get overviewDesc2;

  /// No description provided for @overviewTitle3.
  ///
  /// In en, this message translates to:
  /// **'Real-Time Vehicle Tracking & Route Analytics'**
  String get overviewTitle3;

  /// No description provided for @overviewDesc3.
  ///
  /// In en, this message translates to:
  /// **'Track waste collection vehicles in real time with GPS, optimize daily pickup routes, and monitor landfill operations with complete transparency.'**
  String get overviewDesc3;

  /// No description provided for @doorToDoorService.
  ///
  /// In en, this message translates to:
  /// **'DOOR-TO-DOOR SERVICE'**
  String get doorToDoorService;

  /// No description provided for @collecting.
  ///
  /// In en, this message translates to:
  /// **'COLLECTING'**
  String get collecting;

  /// No description provided for @routeTracked.
  ///
  /// In en, this message translates to:
  /// **'ROUTE TRACKED'**
  String get routeTracked;

  /// No description provided for @wetWaste.
  ///
  /// In en, this message translates to:
  /// **'WET'**
  String get wetWaste;

  /// No description provided for @dryWaste.
  ///
  /// In en, this message translates to:
  /// **'DRY'**
  String get dryWaste;

  /// No description provided for @swachhBharatMission.
  ///
  /// In en, this message translates to:
  /// **'SWACHH BHARAT MISSION (SBM)'**
  String get swachhBharatMission;

  /// No description provided for @bioWaste.
  ///
  /// In en, this message translates to:
  /// **'BIO'**
  String get bioWaste;

  /// No description provided for @recycleWaste.
  ///
  /// In en, this message translates to:
  /// **'RECYCLE'**
  String get recycleWaste;

  /// No description provided for @hazardWaste.
  ///
  /// In en, this message translates to:
  /// **'HAZARD'**
  String get hazardWaste;

  /// No description provided for @sbmHub.
  ///
  /// In en, this message translates to:
  /// **'SBM VLTS HUB'**
  String get sbmHub;

  /// No description provided for @cleanCityKpi.
  ///
  /// In en, this message translates to:
  /// **'Clean City KPI'**
  String get cleanCityKpi;

  /// No description provided for @smartSanitation.
  ///
  /// In en, this message translates to:
  /// **'SMART SANITATION'**
  String get smartSanitation;

  /// No description provided for @realTimeTracking.
  ///
  /// In en, this message translates to:
  /// **'REAL-TIME GPS TRACKING'**
  String get realTimeTracking;

  /// No description provided for @activeFleet.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE FLEET'**
  String get activeFleet;

  /// No description provided for @onRoute.
  ///
  /// In en, this message translates to:
  /// **'ON ROUTE'**
  String get onRoute;

  /// No description provided for @routeOptimized.
  ///
  /// In en, this message translates to:
  /// **'ROUTE OPTIMIZED'**
  String get routeOptimized;

  /// No description provided for @transferStation.
  ///
  /// In en, this message translates to:
  /// **'TRANSFER STATION'**
  String get transferStation;

  /// No description provided for @fleetTrackingSample.
  ///
  /// In en, this message translates to:
  /// **'Fleet #08 • Sector 4B'**
  String get fleetTrackingSample;

  /// No description provided for @wasteCollectedThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Waste Collected This Month'**
  String get wasteCollectedThisMonth;

  /// No description provided for @targetProgressSummary.
  ///
  /// In en, this message translates to:
  /// **'of 3,500 MT Target • 67% • 8 Zones Active'**
  String get targetProgressSummary;

  /// No description provided for @totalUlbs.
  ///
  /// In en, this message translates to:
  /// **'Total ULB(s)'**
  String get totalUlbs;

  /// No description provided for @totalWards.
  ///
  /// In en, this message translates to:
  /// **'Total Wards'**
  String get totalWards;

  /// No description provided for @registeredFleet.
  ///
  /// In en, this message translates to:
  /// **'Registered Fleet'**
  String get registeredFleet;

  /// No description provided for @collectionTrend.
  ///
  /// In en, this message translates to:
  /// **'Collection Trend • October'**
  String get collectionTrend;

  /// No description provided for @collectionTrendRange.
  ///
  /// In en, this message translates to:
  /// **'0 — 140 MT daily'**
  String get collectionTrendRange;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @wetWasteTitle.
  ///
  /// In en, this message translates to:
  /// **'Wet / Organic Waste'**
  String get wetWasteTitle;

  /// No description provided for @wetWasteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Kitchen, food & market organic waste'**
  String get wetWasteSubtitle;

  /// No description provided for @dryWasteTitle.
  ///
  /// In en, this message translates to:
  /// **'Dry / Recyclable Waste'**
  String get dryWasteTitle;

  /// No description provided for @dryWasteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Plastic, paper, metal & glass items'**
  String get dryWasteSubtitle;

  /// No description provided for @hazardousWasteTitle.
  ///
  /// In en, this message translates to:
  /// **'Hazardous & Sanitary'**
  String get hazardousWasteTitle;

  /// No description provided for @hazardousWasteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Chemical, medical & sanitary waste'**
  String get hazardousWasteSubtitle;

  /// No description provided for @inertWasteTitle.
  ///
  /// In en, this message translates to:
  /// **'Inert & Construction Debris'**
  String get inertWasteTitle;

  /// No description provided for @inertWasteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Road dust, silt, building rubble'**
  String get inertWasteSubtitle;

  /// No description provided for @fleetOperations.
  ///
  /// In en, this message translates to:
  /// **'Live Fleet & Ward Status'**
  String get fleetOperations;

  /// No description provided for @wardNorth.
  ///
  /// In en, this message translates to:
  /// **'Ward 12 • North Zone'**
  String get wardNorth;

  /// No description provided for @wardCentral.
  ///
  /// In en, this message translates to:
  /// **'Ward 07 • Central Market'**
  String get wardCentral;

  /// No description provided for @wardEast.
  ///
  /// In en, this message translates to:
  /// **'Ward 04 • East Enclave'**
  String get wardEast;

  /// No description provided for @truckCollectingStatus.
  ///
  /// In en, this message translates to:
  /// **'Collecting • 88% complete'**
  String get truckCollectingStatus;

  /// No description provided for @truckEnRouteStatus.
  ///
  /// In en, this message translates to:
  /// **'En route to Transfer Station'**
  String get truckEnRouteStatus;

  /// No description provided for @truckCompletedStatus.
  ///
  /// In en, this message translates to:
  /// **'Route Completed • 24.2 MT'**
  String get truckCompletedStatus;

  /// No description provided for @monthSelector.
  ///
  /// In en, this message translates to:
  /// **'October 2026'**
  String get monthSelector;

  /// No description provided for @compactHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Waste Summary • 2,348 MT'**
  String get compactHeaderTitle;

  /// No description provided for @profileRole.
  ///
  /// In en, this message translates to:
  /// **'Fleet Operations Manager'**
  String get profileRole;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @routeAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Route Analytics'**
  String get routeAnalytics;

  /// No description provided for @vehicleTracking.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Tracking'**
  String get vehicleTracking;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @dashboardModules.
  ///
  /// In en, this message translates to:
  /// **'Dashboard Modules'**
  String get dashboardModules;

  /// No description provided for @attendanceDashboard.
  ///
  /// In en, this message translates to:
  /// **'Attendance Dashboard'**
  String get attendanceDashboard;

  /// No description provided for @attendanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Staff & Driver Records'**
  String get attendanceSubtitle;

  /// No description provided for @ulbProgressReport.
  ///
  /// In en, this message translates to:
  /// **'ULB Progress Report'**
  String get ulbProgressReport;

  /// No description provided for @ulbWiseReport.
  ///
  /// In en, this message translates to:
  /// **'ULB wise Report'**
  String get ulbWiseReport;

  /// No description provided for @ulbProgressReportToday.
  ///
  /// In en, this message translates to:
  /// **'ULB Performance today - by ULB'**
  String get ulbProgressReportToday;

  /// No description provided for @swachhtaAppComplaints.
  ///
  /// In en, this message translates to:
  /// **'Swachhta App Complaints'**
  String get swachhtaAppComplaints;

  /// No description provided for @employeeType.
  ///
  /// In en, this message translates to:
  /// **'Employee Type'**
  String get employeeType;

  /// No description provided for @vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Type'**
  String get vehicleType;

  /// No description provided for @driver.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get driver;

  /// No description provided for @helper.
  ///
  /// In en, this message translates to:
  /// **'Helper'**
  String get helper;

  /// No description provided for @sanitaryWorker.
  ///
  /// In en, this message translates to:
  /// **'Sanitary Worker'**
  String get sanitaryWorker;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get others;

  /// No description provided for @d2dTipper.
  ///
  /// In en, this message translates to:
  /// **'D2D Tipper'**
  String get d2dTipper;

  /// No description provided for @tractor.
  ///
  /// In en, this message translates to:
  /// **'Tractor'**
  String get tractor;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// No description provided for @routeCoverage.
  ///
  /// In en, this message translates to:
  /// **'Route Coverage'**
  String get routeCoverage;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @trips.
  ///
  /// In en, this message translates to:
  /// **'Trips'**
  String get trips;

  /// No description provided for @notReporting.
  ///
  /// In en, this message translates to:
  /// **'Not Reporting'**
  String get notReporting;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @complaints.
  ///
  /// In en, this message translates to:
  /// **'Complaints'**
  String get complaints;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @systemTagline.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Location Tracking System'**
  String get systemTagline;

  /// No description provided for @initializingTelemetry.
  ///
  /// In en, this message translates to:
  /// **'Initializing Fleet Telemetry...'**
  String get initializingTelemetry;

  /// No description provided for @connectingGps.
  ///
  /// In en, this message translates to:
  /// **'Connecting to VLTS Network...'**
  String get connectingGps;

  /// No description provided for @systemReady.
  ///
  /// In en, this message translates to:
  /// **'System Ready • Welcome'**
  String get systemReady;

  /// No description provided for @swachhBharatTagline.
  ///
  /// In en, this message translates to:
  /// **'Swachh Bharat Mission (Urban)'**
  String get swachhBharatTagline;

  /// No description provided for @smartWasteManagementSystem.
  ///
  /// In en, this message translates to:
  /// **'Smart Waste Management System'**
  String get smartWasteManagementSystem;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get inProgress;

  /// No description provided for @resolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get resolved;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @searchComplaints.
  ///
  /// In en, this message translates to:
  /// **'Search by ID, citizen, details...'**
  String get searchComplaints;

  /// No description provided for @allUlbs.
  ///
  /// In en, this message translates to:
  /// **'All ULBs'**
  String get allUlbs;

  /// No description provided for @nagarNigam.
  ///
  /// In en, this message translates to:
  /// **'Nagar Nigam'**
  String get nagarNigam;

  /// No description provided for @nagarPalikaParishad.
  ///
  /// In en, this message translates to:
  /// **'Nagar Palika Parishad'**
  String get nagarPalikaParishad;

  /// No description provided for @nagarPanchayat.
  ///
  /// In en, this message translates to:
  /// **'Nagar Panchayat'**
  String get nagarPanchayat;

  /// No description provided for @dateFilter.
  ///
  /// In en, this message translates to:
  /// **'Date Filter'**
  String get dateFilter;

  /// No description provided for @fromDate.
  ///
  /// In en, this message translates to:
  /// **'From Date'**
  String get fromDate;

  /// No description provided for @toDate.
  ///
  /// In en, this message translates to:
  /// **'To Date'**
  String get toDate;

  /// No description provided for @toDateValidationError.
  ///
  /// In en, this message translates to:
  /// **'To Date cannot be earlier than From Date'**
  String get toDateValidationError;

  /// No description provided for @ulbType.
  ///
  /// In en, this message translates to:
  /// **'ULB Type'**
  String get ulbType;

  /// No description provided for @resetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset Filters'**
  String get resetFilters;

  /// No description provided for @selectComplaintType.
  ///
  /// In en, this message translates to:
  /// **'Select Complaint Type'**
  String get selectComplaintType;

  /// No description provided for @allComplaintTypes.
  ///
  /// In en, this message translates to:
  /// **'All Complaint Types'**
  String get allComplaintTypes;

  /// No description provided for @noComplaintsFound.
  ///
  /// In en, this message translates to:
  /// **'No complaints found'**
  String get noComplaintsFound;

  /// No description provided for @tryAdjustingFilters.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your search query or filters'**
  String get tryAdjustingFilters;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumber;

  /// No description provided for @designation.
  ///
  /// In en, this message translates to:
  /// **'Designation'**
  String get designation;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @emailId.
  ///
  /// In en, this message translates to:
  /// **'Email ID'**
  String get emailId;

  /// No description provided for @userLevel.
  ///
  /// In en, this message translates to:
  /// **'User Level'**
  String get userLevel;

  /// No description provided for @profileInformation.
  ///
  /// In en, this message translates to:
  /// **'Profile Information'**
  String get profileInformation;

  /// No description provided for @officialInformation.
  ///
  /// In en, this message translates to:
  /// **'Official Information'**
  String get officialInformation;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @changeTheme.
  ///
  /// In en, this message translates to:
  /// **'Change Theme'**
  String get changeTheme;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @ulbWiseDetails.
  ///
  /// In en, this message translates to:
  /// **'ULB-wise Details'**
  String get ulbWiseDetails;

  /// No description provided for @allUlb.
  ///
  /// In en, this message translates to:
  /// **'All ULB'**
  String get allUlb;

  /// No description provided for @getDetails.
  ///
  /// In en, this message translates to:
  /// **'Get Details'**
  String get getDetails;

  /// No description provided for @selectUlb.
  ///
  /// In en, this message translates to:
  /// **'Select ULB'**
  String get selectUlb;

  /// No description provided for @wards.
  ///
  /// In en, this message translates to:
  /// **'Wards'**
  String get wards;

  /// No description provided for @vehiclesRegistered.
  ///
  /// In en, this message translates to:
  /// **'Vehicles Registered'**
  String get vehiclesRegistered;

  /// No description provided for @d2dVehicles.
  ///
  /// In en, this message translates to:
  /// **'D2D Vehicles'**
  String get d2dVehicles;

  /// No description provided for @registered.
  ///
  /// In en, this message translates to:
  /// **'Registered'**
  String get registered;

  /// No description provided for @target.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get target;

  /// No description provided for @sanitaryInspector.
  ///
  /// In en, this message translates to:
  /// **'Sanitary Inspector'**
  String get sanitaryInspector;

  /// No description provided for @environmentInspector.
  ///
  /// In en, this message translates to:
  /// **'Environment Inspector'**
  String get environmentInspector;

  /// No description provided for @employee.
  ///
  /// In en, this message translates to:
  /// **'Employee'**
  String get employee;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No data found'**
  String get noDataFound;

  /// No description provided for @getReport.
  ///
  /// In en, this message translates to:
  /// **'Get Report'**
  String get getReport;

  /// No description provided for @coveredWards.
  ///
  /// In en, this message translates to:
  /// **'Covered Wards'**
  String get coveredWards;

  /// No description provided for @notCovered.
  ///
  /// In en, this message translates to:
  /// **'Not Covered'**
  String get notCovered;

  /// No description provided for @totalVehicles.
  ///
  /// In en, this message translates to:
  /// **'Total Vehicles'**
  String get totalVehicles;

  /// No description provided for @activeVehicles.
  ///
  /// In en, this message translates to:
  /// **'Active Vehicles'**
  String get activeVehicles;

  /// No description provided for @inactiveVehicles.
  ///
  /// In en, this message translates to:
  /// **'Inactive Vehicles'**
  String get inactiveVehicles;

  /// No description provided for @neverSentData.
  ///
  /// In en, this message translates to:
  /// **'Never Sent Data'**
  String get neverSentData;

  /// No description provided for @reachedWard.
  ///
  /// In en, this message translates to:
  /// **'Reached Ward'**
  String get reachedWard;

  /// No description provided for @notReached.
  ///
  /// In en, this message translates to:
  /// **'Not Reached'**
  String get notReached;

  /// No description provided for @assignedRoute.
  ///
  /// In en, this message translates to:
  /// **'Assigned Route (KM)'**
  String get assignedRoute;

  /// No description provided for @matchedRoute.
  ///
  /// In en, this message translates to:
  /// **'Matched Route (KM)'**
  String get matchedRoute;

  /// No description provided for @uncoveredRoute.
  ///
  /// In en, this message translates to:
  /// **'Uncovered Route (KM)'**
  String get uncoveredRoute;

  /// No description provided for @coveragePercent.
  ///
  /// In en, this message translates to:
  /// **'Coverage %'**
  String get coveragePercent;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @nicFooter.
  ///
  /// In en, this message translates to:
  /// **'National Informatics Centre, Uttarakhand'**
  String get nicFooter;

  /// No description provided for @present.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get present;

  /// No description provided for @absent.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get absent;

  /// No description provided for @leave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leave;

  /// No description provided for @notMarked.
  ///
  /// In en, this message translates to:
  /// **'Not Marked'**
  String get notMarked;

  /// No description provided for @totalStaff.
  ///
  /// In en, this message translates to:
  /// **'Total Staff'**
  String get totalStaff;

  /// No description provided for @attendanceOverview.
  ///
  /// In en, this message translates to:
  /// **'Attendance Overview'**
  String get attendanceOverview;

  /// No description provided for @searchUlb.
  ///
  /// In en, this message translates to:
  /// **'Search ULB...'**
  String get searchUlb;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @citizen.
  ///
  /// In en, this message translates to:
  /// **'Citizen'**
  String get citizen;

  /// No description provided for @enterMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter 10-digit mobile number'**
  String get enterMobileNumber;

  /// No description provided for @enterYourMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter 10-digit mobile number'**
  String get enterYourMobileNumber;

  /// No description provided for @invalidMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid 10-digit mobile number'**
  String get invalidMobileNumber;

  /// No description provided for @citizenLoginUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Citizen login API is not configured yet.'**
  String get citizenLoginUnavailable;

  /// No description provided for @loginAsAdmin.
  ///
  /// In en, this message translates to:
  /// **'Login as Admin'**
  String get loginAsAdmin;

  /// No description provided for @loginAsCitizen.
  ///
  /// In en, this message translates to:
  /// **'Login as Citizen'**
  String get loginAsCitizen;

  /// No description provided for @otpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otpVerification;

  /// No description provided for @otpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 4-digit OTP sent to +91 {mobile}'**
  String otpSubtitle(String mobile);

  /// No description provided for @verifyOtp.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get verifyOtp;

  /// No description provided for @resendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOtp;

  /// No description provided for @didntReceiveOtp.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive the OTP?'**
  String get didntReceiveOtp;

  /// No description provided for @enterCompleteOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 4-digit OTP.'**
  String get enterCompleteOtp;

  /// No description provided for @invalidOtpError.
  ///
  /// In en, this message translates to:
  /// **'Invalid OTP. Please enter 1234.'**
  String get invalidOtpError;

  /// No description provided for @otpVerifiedSuccess.
  ///
  /// In en, this message translates to:
  /// **'OTP verified successfully.'**
  String get otpVerifiedSuccess;

  /// No description provided for @otpResentSuccess.
  ///
  /// In en, this message translates to:
  /// **'OTP resent to +91 {mobile}'**
  String otpResentSuccess(String mobile);

  /// No description provided for @pressBackAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get pressBackAgainToExit;

  /// No description provided for @markAttendance.
  ///
  /// In en, this message translates to:
  /// **'Mark Attendance'**
  String get markAttendance;

  /// No description provided for @selectWard.
  ///
  /// In en, this message translates to:
  /// **'Select Ward'**
  String get selectWard;

  /// No description provided for @allWards.
  ///
  /// In en, this message translates to:
  /// **'All Wards'**
  String get allWards;

  /// No description provided for @searchEmployeeHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or phone...'**
  String get searchEmployeeHint;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @attendanceSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Attendance submitted successfully'**
  String get attendanceSubmitted;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @logoutConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirmationMessage;

  /// No description provided for @submitAttendanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Submit Attendance'**
  String get submitAttendanceTitle;

  /// No description provided for @submitAttendanceMessage.
  ///
  /// In en, this message translates to:
  /// **'Choose how you would like to save or submit today\'s attendance.'**
  String get submitAttendanceMessage;

  /// No description provided for @saveAsDraft.
  ///
  /// In en, this message translates to:
  /// **'Save as Draft'**
  String get saveAsDraft;

  /// No description provided for @attendanceDraftSaved.
  ///
  /// In en, this message translates to:
  /// **'Attendance saved as draft'**
  String get attendanceDraftSaved;

  /// No description provided for @finalSubmission.
  ///
  /// In en, this message translates to:
  /// **'Final Submission'**
  String get finalSubmission;

  /// No description provided for @confirmFinalSubmissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Final Submission'**
  String get confirmFinalSubmissionTitle;

  /// No description provided for @confirmFinalSubmissionMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to submit the final attendance? Once submitted, it cannot be modified.'**
  String get confirmFinalSubmissionMessage;

  /// No description provided for @parking.
  ///
  /// In en, this message translates to:
  /// **'Parking'**
  String get parking;

  /// No description provided for @selectParking.
  ///
  /// In en, this message translates to:
  /// **'Select Parking'**
  String get selectParking;

  /// No description provided for @allParkings.
  ///
  /// In en, this message translates to:
  /// **'All Parkings'**
  String get allParkings;

  /// No description provided for @todayDateTime.
  ///
  /// In en, this message translates to:
  /// **'Today Date & Time'**
  String get todayDateTime;

  /// No description provided for @attendanceMarkingWindow.
  ///
  /// In en, this message translates to:
  /// **'Attendance Marking Window: 06:00:00 to 14:00:00'**
  String get attendanceMarkingWindow;

  /// No description provided for @attendanceReport.
  ///
  /// In en, this message translates to:
  /// **'Attendance Report'**
  String get attendanceReport;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get endDate;

  /// No description provided for @fetchResults.
  ///
  /// In en, this message translates to:
  /// **'Fetch Results'**
  String get fetchResults;

  /// No description provided for @srNo.
  ///
  /// In en, this message translates to:
  /// **'Sr. No.'**
  String get srNo;

  /// No description provided for @employeeId.
  ///
  /// In en, this message translates to:
  /// **'Employee ID'**
  String get employeeId;

  /// No description provided for @workingDays.
  ///
  /// In en, this message translates to:
  /// **'Working Days'**
  String get workingDays;

  /// No description provided for @unknownDays.
  ///
  /// In en, this message translates to:
  /// **'Unknown Days'**
  String get unknownDays;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @coName.
  ///
  /// In en, this message translates to:
  /// **'C/O Name'**
  String get coName;

  /// No description provided for @supervisorName.
  ///
  /// In en, this message translates to:
  /// **'Supervisor'**
  String get supervisorName;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeLabel;

  /// No description provided for @searchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchLabel;

  /// No description provided for @summaryReport.
  ///
  /// In en, this message translates to:
  /// **'Summary Report'**
  String get summaryReport;

  /// No description provided for @vehicleLoadEntry.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Load Entry'**
  String get vehicleLoadEntry;

  /// No description provided for @vehicleNo.
  ///
  /// In en, this message translates to:
  /// **'Vehicle No'**
  String get vehicleNo;

  /// No description provided for @selectVehicleNo.
  ///
  /// In en, this message translates to:
  /// **'Select Vehicle No'**
  String get selectVehicleNo;

  /// No description provided for @ulb.
  ///
  /// In en, this message translates to:
  /// **'ULB'**
  String get ulb;

  /// No description provided for @ward.
  ///
  /// In en, this message translates to:
  /// **'Ward'**
  String get ward;

  /// No description provided for @selectWards.
  ///
  /// In en, this message translates to:
  /// **'Select Wards'**
  String get selectWards;

  /// No description provided for @inOut.
  ///
  /// In en, this message translates to:
  /// **'In / Out'**
  String get inOut;

  /// No description provided for @selectInOut.
  ///
  /// In en, this message translates to:
  /// **'Select In / Out'**
  String get selectInOut;

  /// No description provided for @inOption.
  ///
  /// In en, this message translates to:
  /// **'In'**
  String get inOption;

  /// No description provided for @outOption.
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get outOption;

  /// No description provided for @place.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get place;

  /// No description provided for @selectPlace.
  ///
  /// In en, this message translates to:
  /// **'Select Place'**
  String get selectPlace;

  /// No description provided for @grossWeight.
  ///
  /// In en, this message translates to:
  /// **'Gross Weight'**
  String get grossWeight;

  /// No description provided for @emptyWeight.
  ///
  /// In en, this message translates to:
  /// **'Empty Weight'**
  String get emptyWeight;

  /// No description provided for @netWeight.
  ///
  /// In en, this message translates to:
  /// **'Net Weight'**
  String get netWeight;

  /// No description provided for @emptyWeightExceedsGrossError.
  ///
  /// In en, this message translates to:
  /// **'Empty Weight cannot exceed Gross Weight'**
  String get emptyWeightExceedsGrossError;

  /// No description provided for @weighmentSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Vehicle weighment details submitted'**
  String get weighmentSubmitted;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @pleaseFillRequiredFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill all required fields'**
  String get pleaseFillRequiredFields;

  /// No description provided for @dailyReporting.
  ///
  /// In en, this message translates to:
  /// **'Daily Reporting'**
  String get dailyReporting;

  /// No description provided for @stepBasicInfo.
  ///
  /// In en, this message translates to:
  /// **'Basic Info'**
  String get stepBasicInfo;

  /// No description provided for @stepActivities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get stepActivities;

  /// No description provided for @stepStatistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get stepStatistics;

  /// No description provided for @stepWardLocation.
  ///
  /// In en, this message translates to:
  /// **'Ward & Photo'**
  String get stepWardLocation;

  /// No description provided for @stepSummaryChallenges.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get stepSummaryChallenges;

  /// No description provided for @stepPerformance.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get stepPerformance;

  /// No description provided for @stepCertification.
  ///
  /// In en, this message translates to:
  /// **'Review & Submit'**
  String get stepCertification;

  /// No description provided for @selectYourUlb.
  ///
  /// In en, this message translates to:
  /// **'Select Your ULB'**
  String get selectYourUlb;

  /// No description provided for @district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// No description provided for @selectDistrict.
  ///
  /// In en, this message translates to:
  /// **'Select District'**
  String get selectDistrict;

  /// No description provided for @officeNameDesignation.
  ///
  /// In en, this message translates to:
  /// **'Office Name / Designation'**
  String get officeNameDesignation;

  /// No description provided for @enterOfficeDesignation.
  ///
  /// In en, this message translates to:
  /// **'Enter office name or designation'**
  String get enterOfficeDesignation;

  /// No description provided for @saveAndNext.
  ///
  /// In en, this message translates to:
  /// **'Save & Next'**
  String get saveAndNext;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @enterDailyActivities.
  ///
  /// In en, this message translates to:
  /// **'Enter Daily Activities'**
  String get enterDailyActivities;

  /// No description provided for @enterActivitiesHint.
  ///
  /// In en, this message translates to:
  /// **'Describe today\'s daily activities...'**
  String get enterActivitiesHint;

  /// No description provided for @dailyActivityStatistics.
  ///
  /// In en, this message translates to:
  /// **'Daily Activity Statistics'**
  String get dailyActivityStatistics;

  /// No description provided for @electedRepresentative.
  ///
  /// In en, this message translates to:
  /// **'Elected Representative'**
  String get electedRepresentative;

  /// No description provided for @awarenessDrives.
  ///
  /// In en, this message translates to:
  /// **'Awareness Drives'**
  String get awarenessDrives;

  /// No description provided for @citizensReached.
  ///
  /// In en, this message translates to:
  /// **'Citizens Reached'**
  String get citizensReached;

  /// No description provided for @rwasCovered.
  ///
  /// In en, this message translates to:
  /// **'RWAs Covered'**
  String get rwasCovered;

  /// No description provided for @householdsAudited.
  ///
  /// In en, this message translates to:
  /// **'Households Audited'**
  String get householdsAudited;

  /// No description provided for @fundCompliments.
  ///
  /// In en, this message translates to:
  /// **'Fund Compliments'**
  String get fundCompliments;

  /// No description provided for @bwgNotices.
  ///
  /// In en, this message translates to:
  /// **'BWG Notices'**
  String get bwgNotices;

  /// No description provided for @plasticCollectedKg.
  ///
  /// In en, this message translates to:
  /// **'Plastic Collected (Kg)'**
  String get plasticCollectedKg;

  /// No description provided for @treesPlanted.
  ///
  /// In en, this message translates to:
  /// **'Trees Planted'**
  String get treesPlanted;

  /// No description provided for @schoolsCovered.
  ///
  /// In en, this message translates to:
  /// **'Schools Covered'**
  String get schoolsCovered;

  /// No description provided for @studentsPledged.
  ///
  /// In en, this message translates to:
  /// **'Students Pledged'**
  String get studentsPledged;

  /// No description provided for @householdsBilled.
  ///
  /// In en, this message translates to:
  /// **'Households Billed'**
  String get householdsBilled;

  /// No description provided for @compostDistributed.
  ///
  /// In en, this message translates to:
  /// **'Compost Distributed'**
  String get compostDistributed;

  /// No description provided for @workersTrainedPpe.
  ///
  /// In en, this message translates to:
  /// **'Workers Trained / PPE'**
  String get workersTrainedPpe;

  /// No description provided for @selectYourWard.
  ///
  /// In en, this message translates to:
  /// **'Select Your Ward'**
  String get selectYourWard;

  /// No description provided for @locationName.
  ///
  /// In en, this message translates to:
  /// **'Location Name'**
  String get locationName;

  /// No description provided for @enterLocationName.
  ///
  /// In en, this message translates to:
  /// **'Enter location name'**
  String get enterLocationName;

  /// No description provided for @uploadPhoto.
  ///
  /// In en, this message translates to:
  /// **'Upload Photo'**
  String get uploadPhoto;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @uploadedPhotos.
  ///
  /// In en, this message translates to:
  /// **'Uploaded Photos'**
  String get uploadedPhotos;

  /// No description provided for @todaysOverallStatus.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Overall Activity Status'**
  String get todaysOverallStatus;

  /// No description provided for @challengesFaced.
  ///
  /// In en, this message translates to:
  /// **'Challenges / Obstacles Faced'**
  String get challengesFaced;

  /// No description provided for @bestPractices.
  ///
  /// In en, this message translates to:
  /// **'Best Practices / Highlights'**
  String get bestPractices;

  /// No description provided for @supportNeeded.
  ///
  /// In en, this message translates to:
  /// **'Support Needed from Directorate / District'**
  String get supportNeeded;

  /// No description provided for @totalAwarenessDrives.
  ///
  /// In en, this message translates to:
  /// **'Total Awareness Drives'**
  String get totalAwarenessDrives;

  /// No description provided for @totalCitizensReached.
  ///
  /// In en, this message translates to:
  /// **'Total Citizens Reached'**
  String get totalCitizensReached;

  /// No description provided for @ulbSelfAssessment.
  ///
  /// In en, this message translates to:
  /// **'ULB Self Assessment'**
  String get ulbSelfAssessment;

  /// No description provided for @selectAssessment.
  ///
  /// In en, this message translates to:
  /// **'Select Assessment'**
  String get selectAssessment;

  /// No description provided for @certificationStatement.
  ///
  /// In en, this message translates to:
  /// **'I hereby certify that the daily reporting information and statistics provided above are true and accurate to the best of my knowledge.'**
  String get certificationStatement;

  /// No description provided for @iCertifyConfirm.
  ///
  /// In en, this message translates to:
  /// **'I confirm the above certification statement'**
  String get iCertifyConfirm;

  /// No description provided for @submitReport.
  ///
  /// In en, this message translates to:
  /// **'Submit Report'**
  String get submitReport;

  /// No description provided for @dailyReportSubmittedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Daily report submitted successfully'**
  String get dailyReportSubmittedSuccess;

  /// No description provided for @pleaseCompleteRequiredStepFields.
  ///
  /// In en, this message translates to:
  /// **'Please complete all required fields in this step'**
  String get pleaseCompleteRequiredStepFields;

  /// No description provided for @pleaseCertifyBeforeSubmit.
  ///
  /// In en, this message translates to:
  /// **'Please accept the certification checkbox before submitting'**
  String get pleaseCertifyBeforeSubmit;

  /// No description provided for @vehicleLoadSummaryReport.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Load Summary Report'**
  String get vehicleLoadSummaryReport;

  /// No description provided for @loadType.
  ///
  /// In en, this message translates to:
  /// **'Load Type'**
  String get loadType;

  /// No description provided for @selectLoadType.
  ///
  /// In en, this message translates to:
  /// **'Select Load Type'**
  String get selectLoadType;

  /// No description provided for @grossWeightQtl.
  ///
  /// In en, this message translates to:
  /// **'Gross Weight in QTL (A)'**
  String get grossWeightQtl;

  /// No description provided for @emptyWeightQtl.
  ///
  /// In en, this message translates to:
  /// **'Empty Weight in QTL (B)'**
  String get emptyWeightQtl;

  /// No description provided for @netWeightQtl.
  ///
  /// In en, this message translates to:
  /// **'Net Weight in QTL (A-B)'**
  String get netWeightQtl;

  /// No description provided for @totalRecords.
  ///
  /// In en, this message translates to:
  /// **'Total Reports'**
  String get totalRecords;

  /// No description provided for @attendanceNotYetAvailable.
  ///
  /// In en, this message translates to:
  /// **'Attendance marking is not yet available'**
  String get attendanceNotYetAvailable;

  /// No description provided for @attendanceTimeReached.
  ///
  /// In en, this message translates to:
  /// **'Attendance time has been reached'**
  String get attendanceTimeReached;

  /// No description provided for @remark.
  ///
  /// In en, this message translates to:
  /// **'Remark'**
  String get remark;

  /// No description provided for @enterRemark.
  ///
  /// In en, this message translates to:
  /// **'Enter remark'**
  String get enterRemark;

  /// No description provided for @pleaseEnterRemark.
  ///
  /// In en, this message translates to:
  /// **'Please enter a remark'**
  String get pleaseEnterRemark;

  /// No description provided for @addAddress.
  ///
  /// In en, this message translates to:
  /// **'Add Address'**
  String get addAddress;

  /// No description provided for @addLocationOnMap.
  ///
  /// In en, this message translates to:
  /// **'Add location on map'**
  String get addLocationOnMap;

  /// No description provided for @locationSelected.
  ///
  /// In en, this message translates to:
  /// **'Location selected'**
  String get locationSelected;

  /// No description provided for @flatHouseBuilding.
  ///
  /// In en, this message translates to:
  /// **'Flat, House No., Building, Apartment'**
  String get flatHouseBuilding;

  /// No description provided for @enterFlatHouseBuilding.
  ///
  /// In en, this message translates to:
  /// **'Enter flat, house no., building or apartment'**
  String get enterFlatHouseBuilding;

  /// No description provided for @areaStreetSector.
  ///
  /// In en, this message translates to:
  /// **'Area, Street, Sector, Village'**
  String get areaStreetSector;

  /// No description provided for @enterAreaStreetSector.
  ///
  /// In en, this message translates to:
  /// **'Enter area, street, sector or village'**
  String get enterAreaStreetSector;

  /// No description provided for @landmark.
  ///
  /// In en, this message translates to:
  /// **'Landmark'**
  String get landmark;

  /// No description provided for @enterLandmark.
  ///
  /// In en, this message translates to:
  /// **'E.g. near Apollo Hospital'**
  String get enterLandmark;

  /// No description provided for @pincode.
  ///
  /// In en, this message translates to:
  /// **'Pincode'**
  String get pincode;

  /// No description provided for @enterPincode.
  ///
  /// In en, this message translates to:
  /// **'6-digit pincode'**
  String get enterPincode;

  /// No description provided for @invalidPincode.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid 6-digit pincode'**
  String get invalidPincode;

  /// No description provided for @townCity.
  ///
  /// In en, this message translates to:
  /// **'Town/City'**
  String get townCity;

  /// No description provided for @enterTownCity.
  ///
  /// In en, this message translates to:
  /// **'Enter town or city'**
  String get enterTownCity;

  /// No description provided for @makeDefaultAddress.
  ///
  /// In en, this message translates to:
  /// **'Make this my default address'**
  String get makeDefaultAddress;

  /// No description provided for @saveAddress.
  ///
  /// In en, this message translates to:
  /// **'Save Address'**
  String get saveAddress;

  /// No description provided for @pleaseSelectUlb.
  ///
  /// In en, this message translates to:
  /// **'Please select ULB'**
  String get pleaseSelectUlb;

  /// No description provided for @pleaseSelectWard.
  ///
  /// In en, this message translates to:
  /// **'Please select Ward'**
  String get pleaseSelectWard;

  /// No description provided for @addressSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Address saved successfully'**
  String get addressSavedSuccess;

  /// No description provided for @addressEtaTrackingNote.
  ///
  /// In en, this message translates to:
  /// **'May be used to assist ETA and tracking'**
  String get addressEtaTrackingNote;

  /// No description provided for @allAddresses.
  ///
  /// In en, this message translates to:
  /// **'All Addresses'**
  String get allAddresses;

  /// No description provided for @addNewAddress.
  ///
  /// In en, this message translates to:
  /// **'Add New Address'**
  String get addNewAddress;

  /// No description provided for @defaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultLabel;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Address'**
  String get deleteAddressTitle;

  /// No description provided for @deleteAddressMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this address?'**
  String get deleteAddressMessage;

  /// No description provided for @editAddress.
  ///
  /// In en, this message translates to:
  /// **'Edit Address'**
  String get editAddress;

  /// No description provided for @getEtaForAddress.
  ///
  /// In en, this message translates to:
  /// **'Get ETA for this address'**
  String get getEtaForAddress;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @vehicleStatus.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Status'**
  String get vehicleStatus;

  /// No description provided for @selectedLocation.
  ///
  /// In en, this message translates to:
  /// **'Selected Location'**
  String get selectedLocation;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @selectLocation.
  ///
  /// In en, this message translates to:
  /// **'Select Location'**
  String get selectLocation;

  /// No description provided for @engineOn.
  ///
  /// In en, this message translates to:
  /// **'Engine On'**
  String get engineOn;

  /// No description provided for @engineOff.
  ///
  /// In en, this message translates to:
  /// **'Engine Off'**
  String get engineOff;

  /// No description provided for @liveTracking.
  ///
  /// In en, this message translates to:
  /// **'Live Tracking'**
  String get liveTracking;

  /// No description provided for @historyTracking.
  ///
  /// In en, this message translates to:
  /// **'History Tracking'**
  String get historyTracking;

  /// No description provided for @getEta.
  ///
  /// In en, this message translates to:
  /// **'Get ETA'**
  String get getEta;

  /// No description provided for @estimatedArrivalTime.
  ///
  /// In en, this message translates to:
  /// **'Estimated Arrival Time'**
  String get estimatedArrivalTime;

  /// No description provided for @pleaseSelectAddressFirst.
  ///
  /// In en, this message translates to:
  /// **'Please select a location first'**
  String get pleaseSelectAddressFirst;

  /// No description provided for @complaintNagarNigam.
  ///
  /// In en, this message translates to:
  /// **'Complaint Nagar Nigam'**
  String get complaintNagarNigam;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @enterAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter complaint location / address'**
  String get enterAddress;

  /// No description provided for @enterRemarks.
  ///
  /// In en, this message translates to:
  /// **'Enter Remarks'**
  String get enterRemarks;

  /// No description provided for @enterComplaintDetails.
  ///
  /// In en, this message translates to:
  /// **'Write complaint details...'**
  String get enterComplaintDetails;

  /// No description provided for @clickPicture.
  ///
  /// In en, this message translates to:
  /// **'Click Picture'**
  String get clickPicture;

  /// No description provided for @replacePicture.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replacePicture;

  /// No description provided for @removePicture.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removePicture;

  /// No description provided for @submitComplaint.
  ///
  /// In en, this message translates to:
  /// **'Submit Complaint'**
  String get submitComplaint;

  /// No description provided for @pleaseSelectPicture.
  ///
  /// In en, this message translates to:
  /// **'Please capture or select a picture'**
  String get pleaseSelectPicture;

  /// No description provided for @complaintSubmittedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Complaint submitted successfully'**
  String get complaintSubmittedSuccess;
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
      <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
