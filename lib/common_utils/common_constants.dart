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


  static const String typeAttendance ="1";
  static const String typeUlbwiseReport ="2";
  static const String typeUlbwiseProgressReport ="3";
  static const String typeSwachhtaAppComplaints ="4";
  static const String typeMarkAttendance ="5";

  static const String typeAttendanceReport ="6";
  static const String typeSummaryReport ="7";
  static const String typeVehicleLoadReport ="8";
  static const String typeDumpingZone ="9";
  static const String typeRoadSweepingInspection ="10";
  static const String typeDailyReporting ="11";
  static const String typeVehicleLoadEntry = "12";
  static const String all = 'all';

  /// Attendance Status Codes
  static const String attendancePresent = 'P';
  static const String attendanceAbsent = 'A';
  static const String attendanceLeave = 'L';
  static const String attendanceNotMarked = 'N';

}

/// Top-level constant for direct access
const String successCode = CommonConstants.successCode;
const String failureCode = CommonConstants.failureCode;

