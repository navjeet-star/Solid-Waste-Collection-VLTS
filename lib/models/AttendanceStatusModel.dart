import 'dart:convert';


AttendanceStatusList attendanceStatusListFromJson(String str) => AttendanceStatusList.fromJson(json.decode(str));
String attendanceStatusListToJson(AttendanceStatusList data) => json.encode(data.toJson());
class AttendanceStatusList {
  AttendanceStatusList({
      String? ulb_id, 
      String? ulb_name, 
      String? total_employee, 
      String? present_count, 
      String? absent_count, 
      String? leave_count, 
      String? not_marked_count, 
      String? present_percentage, 
      String? absent_percentage, 
      String? leave_percentage, 
      String? not_marked_percentage, 
      String? ulb_type_name,}){
    _ulb_id = ulb_id;
    _ulb_name = ulb_name;
    _total_employee = total_employee;
    _present_count = present_count;
    _absent_count = absent_count;
    _leave_count = leave_count;
    _not_marked_count = not_marked_count;
    _present_percentage = present_percentage;
    _absent_percentage = absent_percentage;
    _leave_percentage = leave_percentage;
    _not_marked_percentage = not_marked_percentage;
    _ulb_type_name = ulb_type_name;
}

  AttendanceStatusList.fromJson(dynamic json) {
    _ulb_id = json['ulb_id'];
    _ulb_name = json['ulb_name'];
    _total_employee = json['total_employee'];
    _present_count = json['present_count'];
    _absent_count = json['absent_count'];
    _leave_count = json['leave_count'];
    _not_marked_count = json['not_marked_count'];
    _present_percentage = json['present_percentage'];
    _absent_percentage = json['absent_percentage'];
    _leave_percentage = json['leave_percentage'];
    _not_marked_percentage = json['not_marked_percentage'];
    _ulb_type_name = json['ulb_type_name'];
  }
  String? _ulb_id;
  String? _ulb_name;
  String? _total_employee;
  String? _present_count;
  String? _absent_count;
  String? _leave_count;
  String? _not_marked_count;
  String? _present_percentage;
  String? _absent_percentage;
  String? _leave_percentage;
  String? _not_marked_percentage;
  String? _ulb_type_name;
AttendanceStatusList copyWith({  String? ulb_id,
  String? ulb_name,
  String? total_employee,
  String? present_count,
  String? absent_count,
  String? leave_count,
  String? not_marked_count,
  String? present_percentage,
  String? absent_percentage,
  String? leave_percentage,
  String? not_marked_percentage,
  String? ulb_type_name,
}) => AttendanceStatusList(  ulb_id: ulb_id ?? _ulb_id,
  ulb_name: ulb_name ?? _ulb_name,
  total_employee: total_employee ?? _total_employee,
  present_count: present_count ?? _present_count,
  absent_count: absent_count ?? _absent_count,
  leave_count: leave_count ?? _leave_count,
  not_marked_count: not_marked_count ?? _not_marked_count,
  present_percentage: present_percentage ?? _present_percentage,
  absent_percentage: absent_percentage ?? _absent_percentage,
  leave_percentage: leave_percentage ?? _leave_percentage,
  not_marked_percentage: not_marked_percentage ?? _not_marked_percentage,
  ulb_type_name: ulb_type_name ?? _ulb_type_name,
);
  String? get ulb_id => _ulb_id;
  String? get ulb_name => _ulb_name;
  String? get total_employee => _total_employee;
  String? get present_count => _present_count;
  String? get absent_count => _absent_count;
  String? get leave_count => _leave_count;
  String? get not_marked_count => _not_marked_count;
  String? get present_percentage => _present_percentage;
  String? get absent_percentage => _absent_percentage;
  String? get leave_percentage => _leave_percentage;
  String? get not_marked_percentage => _not_marked_percentage;
  String? get ulb_type_name => _ulb_type_name;

  // Convenient typed helpers for UI and filters
  int get totalStaff =>
      int.tryParse(_total_employee ?? '') ??
      (present + absent + leave + notMarked);
  int get present => int.tryParse(_present_count ?? '') ?? 0;
  int get absent => int.tryParse(_absent_count ?? '') ?? 0;
  int get leave => int.tryParse(_leave_count ?? '') ?? 0;
  int get notMarked => int.tryParse(_not_marked_count ?? '') ?? 0;
  String get get_ulb_name => _ulb_name ?? '';
  String get get_ulb_type=> _ulb_type_name ?? '';

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['ulb_id'] = _ulb_id;
    map['ulb_name'] = _ulb_name;
    map['total_employee'] = _total_employee;
    map['present_count'] = _present_count;
    map['absent_count'] = _absent_count;
    map['leave_count'] = _leave_count;
    map['not_marked_count'] = _not_marked_count;
    map['present_percentage'] = _present_percentage;
    map['absent_percentage'] = _absent_percentage;
    map['leave_percentage'] = _leave_percentage;
    map['not_marked_percentage'] = _not_marked_percentage;
    map['ulb_type_name'] = _ulb_type_name;
    return map;
  }

  /// Factory constructor to convert from [UlbProgressData] for fallback
  factory AttendanceStatusList.dummyData(dynamic data) {
    if (data == null) {
      return AttendanceStatusList(
        ulb_name: '',
        total_employee: '0',
        present_count: '0',
        absent_count: '0',
        leave_count: '0',
        not_marked_count: '0',
      );
    }
    final emp = int.tryParse(data.numberOfEmployees?.toString() ?? '') ??
        (int.tryParse(data.employeeCount?.toString() ?? '') ?? 0);
    final vehicles = int.tryParse(data.numberOfVehicles?.toString() ?? '') ?? 0;
    final total = emp > 0 ? emp : (vehicles > 0 ? vehicles * 2 : 25);
    final present = (total * 0.75).round().clamp(1, total);
    final absent = (total * 0.10).round();
    final leave = (total * 0.05).round();
    final notMarked = (total - present - absent - leave).clamp(0, total);

    final name = data.ulb_name?.toString() ?? data.ulb?.toString() ?? '';
    final typeName = name.toLowerCase().contains('nigam')
        ? 'Nagar Nigam'
        : (name.toLowerCase().contains('panchayat')
            ? 'Nagar Panchayat'
            : 'Nagar Palika');

    return AttendanceStatusList(
      ulb_name: name,
      total_employee: total.toString(),
      present_count: present.toString(),
      absent_count: absent.toString(),
      leave_count: leave.toString(),
      not_marked_count: notMarked.toString(),
      ulb_type_name: typeName,
    );
  }

  /// Sample mock list for testing and offline fallback
  static List<AttendanceStatusList> get sampleList => [
        AttendanceStatusList(
          ulb_id: '248441',
          ulb_name: 'Nagar Nigam, Kanvnagri Kotdwar',
          total_employee: '80',
          present_count: '62',
          absent_count: '6',
          leave_count: '4',
          not_marked_count: '8',
          ulb_type_name: 'Nagar Nigam',
        ),
        AttendanceStatusList(
          ulb_id: '248459',
          ulb_name: 'Nagar Nigam, Haldwani',
          total_employee: '152',
          present_count: '118',
          absent_count: '12',
          leave_count: '8',
          not_marked_count: '14',
          ulb_type_name: 'Nagar Nigam',
        ),
        AttendanceStatusList(
          ulb_id: '248449',
          ulb_name: 'Nagar Palika Parishad, Almora',
          total_employee: '130',
          present_count: '98',
          absent_count: '12',
          leave_count: '5',
          not_marked_count: '15',
          ulb_type_name: 'Nagar Palika',
        ),
        AttendanceStatusList(
          ulb_id: '248485',
          ulb_name: 'Nagar Nigam, Haridwar',
          total_employee: '544',
          present_count: '410',
          absent_count: '44',
          leave_count: '25',
          not_marked_count: '65',
          ulb_type_name: 'Nagar Nigam',
        ),
      ];
}

/// Backwards compatibility alias for attendance record item
typedef UlbAttendanceItem = AttendanceStatusList;