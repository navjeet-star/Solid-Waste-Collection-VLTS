
class EmployeDetails {
  final String? employeeId;
  final String? employeeName;
  final String? employeeNameHindi;
  final String? fatherName;
  final String? fatherNameHindi;
  final String? relationshipType;
  final String? employeeTypeId;
  final String? employeeType;
  final String? mobileNumber;
  final String? attendanceStatus;
  final String? wardId;
  final String? wardName;
  final String? parkingId;
  final String? parkingName;
  final bool? isDraft;
  final bool? isFinal;

  // Attendance report details
  final String? supervisorId;
  final String? supervisorName;
  final int? totalDays;
  final int? workingDays;
  final int? presentDays;
  final int? absentDays;
  final int? leaveDays;
  final int? notMarkedDays;
  final String? attendanceDateTime;
  final String? inTime;
  final String? outTime;

  const EmployeDetails({
    this.employeeId,
    this.employeeName,
    this.employeeNameHindi,
    this.fatherName,
    this.fatherNameHindi,
    this.relationshipType,
    this.employeeTypeId,
    this.employeeType,
    this.mobileNumber,
    this.attendanceStatus,
    this.wardId,
    this.wardName,
    this.parkingId,
    this.parkingName,
    this.isDraft,
    this.isFinal,
    this.supervisorId,
    this.supervisorName,
    this.totalDays,
    this.workingDays,
    this.presentDays,
    this.absentDays,
    this.leaveDays,
    this.notMarkedDays,
    this.attendanceDateTime,
    this.inTime,
    this.outTime,
  });

  factory EmployeDetails.fromJson(Map<String, dynamic> json) {
    return EmployeDetails(
      employeeId: json['employee_id']?.toString(),
      employeeName: json['employee_name']?.toString(),
      employeeNameHindi: json['employee_name_hindi']?.toString(),
      fatherName: json['father_name']?.toString(),
      fatherNameHindi: json['father_name_hindi']?.toString(),
      relationshipType: json['relationship_type']?.toString(),
      employeeTypeId: json['employee_type_id']?.toString(),
      employeeType: json['employee_type']?.toString(),
      mobileNumber: json['mobile_number']?.toString(),
      attendanceStatus: json['attendance_status']?.toString(),
      wardId: json['ward_id']?.toString(),
      wardName: json['ward_name']?.toString(),
      parkingId: json['parking_id']?.toString(),
      parkingName: json['parking_name']?.toString(),
      isDraft: json['is_draft'] as bool?,
      isFinal: json['is_final'] as bool?,

      supervisorId: json['supervisor_id']?.toString(),
      supervisorName: json['supervisor_name']?.toString(),
      totalDays: _parseInt(json['total_days']),
      workingDays: _parseInt(json['working_days']),
      presentDays: _parseInt(json['present_days']),
      absentDays: _parseInt(json['absent_days']),
      leaveDays: _parseInt(json['leave_days']),
      notMarkedDays: _parseInt(json['not_marked_days']),
      attendanceDateTime: json['attendance_date_time']?.toString(),
      inTime: json['in_time']?.toString(),
      outTime: json['out_time']?.toString(),
    );
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }

  EmployeDetails copyWith({
    String? employeeId,
    String? employeeName,
    String? employeeNameHindi,
    String? fatherName,
    String? fatherNameHindi,
    String? relationshipType,
    String? employeeTypeId,
    String? employeeType,
    String? mobileNumber,
    String? attendanceStatus,
    String? wardId,
    String? wardName,
    String? parkingId,
    String? parkingName,
    bool? isDraft,
    bool? isFinal,
    String? supervisorId,
    String? supervisorName,
    int? totalDays,
    int? workingDays,
    int? presentDays,
    int? absentDays,
    int? leaveDays,
    int? notMarkedDays,
    String? attendanceDateTime,
    String? inTime,
    String? outTime,
  }) {
    return EmployeDetails(
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      employeeNameHindi: employeeNameHindi ?? this.employeeNameHindi,
      fatherName: fatherName ?? this.fatherName,
      fatherNameHindi: fatherNameHindi ?? this.fatherNameHindi,
      relationshipType: relationshipType ?? this.relationshipType,
      employeeTypeId: employeeTypeId ?? this.employeeTypeId,
      employeeType: employeeType ?? this.employeeType,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      attendanceStatus: attendanceStatus ?? this.attendanceStatus,
      wardId: wardId ?? this.wardId,
      wardName: wardName ?? this.wardName,
      parkingId: parkingId ?? this.parkingId,
      parkingName: parkingName ?? this.parkingName,
      isDraft: isDraft ?? this.isDraft,
      isFinal: isFinal ?? this.isFinal,
      supervisorId: supervisorId ?? this.supervisorId,
      supervisorName: supervisorName ?? this.supervisorName,
      totalDays: totalDays ?? this.totalDays,
      workingDays: workingDays ?? this.workingDays,
      presentDays: presentDays ?? this.presentDays,
      absentDays: absentDays ?? this.absentDays,
      leaveDays: leaveDays ?? this.leaveDays,
      notMarkedDays: notMarkedDays ?? this.notMarkedDays,
      attendanceDateTime: attendanceDateTime ?? this.attendanceDateTime,
      inTime: inTime ?? this.inTime,
      outTime: outTime ?? this.outTime,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'employee_id': employeeId,
      'employee_name': employeeName,
      'employee_name_hindi': employeeNameHindi,
      'father_name': fatherName,
      'father_name_hindi': fatherNameHindi,
      'relationship_type': relationshipType,
      'employee_type_id': employeeTypeId,
      'employee_type': employeeType,
      'mobile_number': mobileNumber,
      'attendance_status': attendanceStatus,
      'ward_id': wardId,
      'ward_name': wardName,
      'parking_id': parkingId,
      'parking_name': parkingName,
      'is_draft': isDraft,
      'is_final': isFinal,
      'supervisor_id': supervisorId,
      'supervisor_name': supervisorName,
      'total_days': totalDays,
      'working_days': workingDays,
      'present_days': presentDays,
      'absent_days': absentDays,
      'leave_days': leaveDays,
      'not_marked_days': notMarkedDays,
      'attendance_date_time': attendanceDateTime,
      'in_time': inTime,
      'out_time': outTime,
    };
  }

  static List<EmployeDetails> get defaultWardEmployees => [
    EmployeDetails(
      employeeId: 'E01',
      employeeName: 'Rajesh Kumar',
      mobileNumber: '9876543210',
      wardId: '1',
      attendanceStatus: '',
    ),
    EmployeDetails(
      employeeId: 'E02',
      employeeName: 'Sunita Devi',
      mobileNumber: '9876543211',
      wardId: '1',
      attendanceStatus: '',
    ),
    EmployeDetails(
      employeeId: 'E03',
      employeeName: 'Amit Verma',
      mobileNumber: '9876543212',
      wardId: '2',
      attendanceStatus: '',
    ),
    EmployeDetails(
      employeeId: 'E04',
      employeeName: 'Priya Rawat',
      mobileNumber: '9876543213',
      wardId: '2',
      attendanceStatus: '',
    ),
    EmployeDetails(
      employeeId: 'E05',
      employeeName: 'Manoj Bisht',
      mobileNumber: '9876543214',
      wardId: '3',
      attendanceStatus: '',
    ),
    EmployeDetails(
      employeeId: 'E06',
      employeeName: 'Kavita Negi',
      mobileNumber: '9876543215',
      wardId: '4',
      attendanceStatus: '',
    ),
  ];

  static List<EmployeDetails> get defaultParkingEmployees => [
    EmployeDetails(
      employeeId: 'P01',
      employeeName: 'Ramesh Chandra',
      mobileNumber: '9876501234',
      wardId: 'P1',
      parkingId: 'P1',
      attendanceStatus: '',
    ),
    EmployeDetails(
      employeeId: 'P02',
      employeeName: 'Deepak Joshi',
      mobileNumber: '9876501235',
      wardId: 'P1',
      parkingId: 'P1',
      attendanceStatus: '',
    ),
    EmployeDetails(
      employeeId: 'P03',
      employeeName: 'Meena Pant',
      mobileNumber: '9876501236',
      wardId: 'P2',
      parkingId: 'P2',
      attendanceStatus: '',
    ),
    EmployeDetails(
      employeeId: 'P04',
      employeeName: 'Suresh Arya',
      mobileNumber: '9876501237',
      wardId: 'P3',
      parkingId: 'P3',
      attendanceStatus: '',
    ),
    EmployeDetails(
      employeeId: 'P05',
      employeeName: 'Geeta Tiwari',
      mobileNumber: '9876501238',
      wardId: 'P4',
      parkingId: 'P4',
      attendanceStatus: '',
    ),
  ];
}
