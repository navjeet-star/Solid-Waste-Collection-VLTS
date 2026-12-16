/// Centralized common application and API constants.
class CommonConstants {
  CommonConstants._();

  /// API Response Status Codes
  static const String success = "S";
  static const String successCode = "S";
  static const String failure = "F";
  static const String failureCode = "F";

  /// General Titles
  static const String successTitle = "Success";
  static const String errorTitle = "Error";
  static const String loginFailedTitle = "Login Failed";

  /// Dashboard Section Type IDs
  static const int dashboardSummaryTypeId = 1;
  static const int dashboardModulesTypeId = 2;
  static const int employeeTypeId = 3;
  static const int vehicleTypeId = 4;
  static const int ulbPerformanceTypeId = 5;


  static const String typeAttendence ="1";
  static const String all = 'all';

}

/// Top-level constant for direct access
const String successCode = CommonConstants.successCode;
const String failureCode = CommonConstants.failureCode;

