/// Employee attendance record managed by `MarkAttendanceViewModel`.
class EmployeeAttendanceRecord {
  static const String statusPresent = 'present';
  static const String statusAbsent = 'absent';
  static const String statusLeave = 'leave';
  static const String statusNotMarked = 'not_marked';

  final String id;
  final String name;
  final String phone;
  final String wardId;
  final String wardName;
  final String status;
  final String? coName;
  final String? supervisorName;
  final String? attendanceDate;
  final String? attendanceTime;

  const EmployeeAttendanceRecord({
    required this.id,
    required this.name,
    required this.phone,
    required this.wardId,
    required this.wardName,
    this.status = statusNotMarked,
    this.coName,
    this.supervisorName,
    this.attendanceDate,
    this.attendanceTime,
  });

  EmployeeAttendanceRecord copyWith({String? status}) {
    return EmployeeAttendanceRecord(
      id: id,
      name: name,
      phone: phone,
      wardId: wardId,
      wardName: wardName,
      status: status ?? this.status,
      coName: coName,
      supervisorName: supervisorName,
      attendanceDate: attendanceDate,
      attendanceTime: attendanceTime,
    );
  }

  static const List<EmployeeAttendanceRecord> defaultWardEmployees =
      <EmployeeAttendanceRecord>[
    EmployeeAttendanceRecord(
      id: 'E01',
      name: 'Rajesh Kumar',
      phone: '9876543210',
      wardId: '1',
      wardName: 'Ward 01 - Mallital',
    ),
    EmployeeAttendanceRecord(
      id: 'E02',
      name: 'Sunita Devi',
      phone: '9876543211',
      wardId: '1',
      wardName: 'Ward 01 - Mallital',
    ),
    EmployeeAttendanceRecord(
      id: 'E03',
      name: 'Amit Verma',
      phone: '9876543212',
      wardId: '2',
      wardName: 'Ward 02 - Tallital',
    ),
    EmployeeAttendanceRecord(
      id: 'E04',
      name: 'Priya Rawat',
      phone: '9876543213',
      wardId: '2',
      wardName: 'Ward 02 - Tallital',
    ),
    EmployeeAttendanceRecord(
      id: 'E05',
      name: 'Manoj Bisht',
      phone: '9876543214',
      wardId: '3',
      wardName: 'Ward 03 - Rajpur',
    ),
    EmployeeAttendanceRecord(
      id: 'E06',
      name: 'Kavita Negi',
      phone: '9876543215',
      wardId: '4',
      wardName: 'Ward 04 - Jakhan',
    ),
  ];

  static const List<EmployeeAttendanceRecord> defaultParkingEmployees =
      <EmployeeAttendanceRecord>[
    EmployeeAttendanceRecord(
      id: 'P01',
      name: 'Ramesh Chandra',
      phone: '9876501234',
      wardId: 'P1',
      wardName: 'Parking 01 - Haldwani',
    ),
    EmployeeAttendanceRecord(
      id: 'P02',
      name: 'Deepak Joshi',
      phone: '9876501235',
      wardId: 'P1',
      wardName: 'Parking 01 - Haldwani',
    ),
    EmployeeAttendanceRecord(
      id: 'P03',
      name: 'Meena Pant',
      phone: '9876501236',
      wardId: 'P2',
      wardName: 'Parking 02 - Kathgodam',
    ),
    EmployeeAttendanceRecord(
      id: 'P04',
      name: 'Suresh Arya',
      phone: '9876501237',
      wardId: 'P3',
      wardName: 'Parking 03 - Nainital',
    ),
    EmployeeAttendanceRecord(
      id: 'P05',
      name: 'Geeta Tiwari',
      phone: '9876501238',
      wardId: 'P4',
      wardName: 'Parking 04 - Almora',
    ),
  ];
}
