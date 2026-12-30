import 'AttendanceTimes.dart';
import 'EmployeDetails.dart';
import 'dart:convert';

/// code : "S"
/// status : 200
/// message : "Employee list fetched successfully"
/// attendance_times : [{"start_time":"00:00:00","end_time":"17:00:00"}]
/// data : [{"employee_id":"2147","employee_name":"munni","employee_name_hindi":"","father_name":"bindar","father_name_hindi":"","relationship_type":"","employee_type_id":"5","employee_type":"Paryavaran Mitra(Sanitary Worker)","mobile_number":"9536763752","attendance_status":"","ward_id":"7","parking_id":"","is_draft":false,"is_final":false},{"employee_id":"2156","employee_name":"sushila","employee_name_hindi":"","father_name":"tirath","father_name_hindi":"","relationship_type":"","employee_type_id":"5","employee_type":"Paryavaran Mitra(Sanitary Worker)","mobile_number":"9897732654","attendance_status":"","ward_id":"7","parking_id":"","is_draft":false,"is_final":false},{"employee_id":"2157","employee_name":"bharat","employee_name_hindi":"","father_name":"ramesh","father_name_hindi":"","relationship_type":"","employee_type_id":"5","employee_type":"Paryavaran Mitra(Sanitary Worker)","mobile_number":"9634613968","attendance_status":"","ward_id":"7","parking_id":"","is_draft":false,"is_final":false},{"employee_id":"2162","employee_name":"sonu","employee_name_hindi":"","father_name":"shivcharan","father_name_hindi":"","relationship_type":"","employee_type_id":"5","employee_type":"Paryavaran Mitra(Sanitary Worker)","mobile_number":"9389344317","attendance_status":"","ward_id":"7","parking_id":"","is_draft":false,"is_final":false},{"employee_id":"2163","employee_name":"Rajeev","employee_name_hindi":"","father_name":"Mahaveer","father_name_hindi":"","relationship_type":"","employee_type_id":"5","employee_type":"Paryavaran Mitra(Sanitary Worker)","mobile_number":"7983595544","attendance_status":"","ward_id":"7","parking_id":"","is_draft":false,"is_final":false},{"employee_id":"2173","employee_name":"suresh","employee_name_hindi":"","father_name":"naurta","father_name_hindi":"","relationship_type":"","employee_type_id":"5","employee_type":"Paryavaran Mitra(Sanitary Worker)","mobile_number":"9897467913","attendance_status":"","ward_id":"7","parking_id":"","is_draft":false,"is_final":false},{"employee_id":"2249","employee_name":"Babla","employee_name_hindi":"बबला","father_name":"Shambhu","father_name_hindi":"शम्भू","relationship_type":"S/O","employee_type_id":"5","employee_type":"Paryavaran Mitra(Sanitary Worker)","mobile_number":"7417193102","attendance_status":"","ward_id":"7","parking_id":"","is_draft":false,"is_final":false},{"employee_id":"2255","employee_name":"Neha","employee_name_hindi":"नेहा ","father_name":"Suraj","father_name_hindi":"सूरज ","relationship_type":"W/O","employee_type_id":"5","employee_type":"Paryavaran Mitra(Sanitary Worker)","mobile_number":"7830111017","attendance_status":"","ward_id":"7","parking_id":"","is_draft":false,"is_final":false}]

MarkAttendanceModel MarkAttendanceModelFromJson(String str) => MarkAttendanceModel.fromJson(json.decode(str));
String MarkAttendanceModelToJson(MarkAttendanceModel data) => json.encode(data.toJson());
class MarkAttendanceModel {
  MarkAttendanceModel({
      String? code, 
      num? status, 
      String? message, 
      List<AttendanceTimes>? attendanceTimes, 
      List<EmployeDetails>? data,}){
    _code = code;
    _status = status;
    _message = message;
    _attendanceTimes = attendanceTimes;
    _data = data;
}

  MarkAttendanceModel.fromJson(dynamic json) {
    _code = json['code'];
    _status = json['status'];
    _message = json['message'];
    if (json['attendance_times'] != null) {
      _attendanceTimes = [];
      json['attendance_times'].forEach((v) {
        _attendanceTimes?.add(AttendanceTimes.fromJson(v));
      });
    }
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(EmployeDetails.fromJson(v));
      });
    }
  }
  String? _code;
  num? _status;
  String? _message;
  List<AttendanceTimes>? _attendanceTimes;
  List<EmployeDetails>? _data;
MarkAttendanceModel copyWith({  String? code,
  num? status,
  String? message,
  List<AttendanceTimes>? attendanceTimes,
  List<EmployeDetails>? data,
}) => MarkAttendanceModel(  code: code ?? _code,
  status: status ?? _status,
  message: message ?? _message,
  attendanceTimes: attendanceTimes ?? _attendanceTimes,
  data: data ?? _data,
);
  String? get code => _code;
  num? get status => _status;
  String? get message => _message;
  List<AttendanceTimes>? get attendanceTimes => _attendanceTimes;
  List<EmployeDetails>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = _code;
    map['status'] = _status;
    map['message'] = _message;
    if (_attendanceTimes != null) {
      map['attendance_times'] = _attendanceTimes?.map((v) => v.toJson()).toList();
    }
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}