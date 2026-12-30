import 'dart:convert';

/// start_time : "00:00:00"
/// end_time : "17:00:00"

AttendanceTimes attendanceTimesFromJson(String str) => AttendanceTimes.fromJson(json.decode(str));
String attendanceTimesToJson(AttendanceTimes data) => json.encode(data.toJson());
class AttendanceTimes {
  AttendanceTimes({
      String? startTime, 
      String? endTime,}){
    _startTime = startTime;
    _endTime = endTime;
}

  AttendanceTimes.fromJson(dynamic json) {
    _startTime = json['start_time'];
    _endTime = json['end_time'];
  }
  String? _startTime;
  String? _endTime;
AttendanceTimes copyWith({  String? startTime,
  String? endTime,
}) => AttendanceTimes(  startTime: startTime ?? _startTime,
  endTime: endTime ?? _endTime,
);
  String? get startTime => _startTime;
  String? get endTime => _endTime;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['start_time'] = _startTime;
    map['end_time'] = _endTime;
    return map;
  }

}