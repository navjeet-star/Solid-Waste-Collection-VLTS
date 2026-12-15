import 'dart:convert';

/// present_count : "0"
/// absent_count : "0"
/// leave_count : "0"
/// not_marked_count : "130"
/// present_percentage : "0.00"
/// absent_percentage : "0.00"
/// leave_percentage : "0.00"
/// not_marked_percentage : "100.00"

Attendance attendanceFromJson(String str) => Attendance.fromJson(json.decode(str));
String attendanceToJson(Attendance data) => json.encode(data.toJson());
class Attendance {
  Attendance({
      String? presentCount, 
      String? absentCount, 
      String? leaveCount, 
      String? notMarkedCount, 
      String? presentPercentage, 
      String? absentPercentage, 
      String? leavePercentage, 
      String? notMarkedPercentage,}){
    _presentCount = presentCount;
    _absentCount = absentCount;
    _leaveCount = leaveCount;
    _notMarkedCount = notMarkedCount;
    _presentPercentage = presentPercentage;
    _absentPercentage = absentPercentage;
    _leavePercentage = leavePercentage;
    _notMarkedPercentage = notMarkedPercentage;
}

  Attendance.fromJson(dynamic json) {
    _presentCount = json['present_count'];
    _absentCount = json['absent_count'];
    _leaveCount = json['leave_count'];
    _notMarkedCount = json['not_marked_count'];
    _presentPercentage = json['present_percentage'];
    _absentPercentage = json['absent_percentage'];
    _leavePercentage = json['leave_percentage'];
    _notMarkedPercentage = json['not_marked_percentage'];
  }
  String? _presentCount;
  String? _absentCount;
  String? _leaveCount;
  String? _notMarkedCount;
  String? _presentPercentage;
  String? _absentPercentage;
  String? _leavePercentage;
  String? _notMarkedPercentage;
Attendance copyWith({  String? presentCount,
  String? absentCount,
  String? leaveCount,
  String? notMarkedCount,
  String? presentPercentage,
  String? absentPercentage,
  String? leavePercentage,
  String? notMarkedPercentage,
}) => Attendance(  presentCount: presentCount ?? _presentCount,
  absentCount: absentCount ?? _absentCount,
  leaveCount: leaveCount ?? _leaveCount,
  notMarkedCount: notMarkedCount ?? _notMarkedCount,
  presentPercentage: presentPercentage ?? _presentPercentage,
  absentPercentage: absentPercentage ?? _absentPercentage,
  leavePercentage: leavePercentage ?? _leavePercentage,
  notMarkedPercentage: notMarkedPercentage ?? _notMarkedPercentage,
);
  String? get presentCount => _presentCount;
  String? get absentCount => _absentCount;
  String? get leaveCount => _leaveCount;
  String? get notMarkedCount => _notMarkedCount;
  String? get presentPercentage => _presentPercentage;
  String? get absentPercentage => _absentPercentage;
  String? get leavePercentage => _leavePercentage;
  String? get notMarkedPercentage => _notMarkedPercentage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['present_count'] = _presentCount;
    map['absent_count'] = _absentCount;
    map['leave_count'] = _leaveCount;
    map['not_marked_count'] = _notMarkedCount;
    map['present_percentage'] = _presentPercentage;
    map['absent_percentage'] = _absentPercentage;
    map['leave_percentage'] = _leavePercentage;
    map['not_marked_percentage'] = _notMarkedPercentage;
    return map;
  }

}