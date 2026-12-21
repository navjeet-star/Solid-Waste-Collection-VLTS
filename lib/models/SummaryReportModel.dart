/// Attendance summary record model for [SummaryReportScreen].
class SummaryReportModel {
  final int? srNo;
  final String? employeeId;
  final String? employeeName;
  final String? mobileNo;
  final String? wardId;
  final String? wardName;
  final int? workingDays;
  final int? present;
  final int? absent;
  final int? leave;
  final int? unknownDays;

  const SummaryReportModel({
    this.srNo,
    this.employeeId,
    this.employeeName,
    this.mobileNo,
    this.wardId,
    this.wardName,
    this.workingDays,
    this.present,
    this.absent,
    this.leave,
    this.unknownDays,
  });

  factory SummaryReportModel.fromJson(Map<String, dynamic> json) {
    return SummaryReportModel(
      srNo: _parseInt(json['sr_no']),
      employeeId: json['employee_id']?.toString(),
      employeeName: json['employee_name']?.toString(),
      mobileNo: json['mobile_no']?.toString(),
      wardId: json['ward_id']?.toString(),
      wardName: json['ward_name']?.toString(),
      workingDays: _parseInt(json['working_days']),
      present: _parseInt(json['present']),
      absent: _parseInt(json['absent']),
      leave: _parseInt(json['leave']),
      unknownDays: _parseInt(json['unknown_days']),
    );
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString().trim());
  }

  static const List<SummaryReportModel> defaultWardSummaryRecords =
      <SummaryReportModel>[
    SummaryReportModel(
      srNo: 1,
      employeeId: 'E01',
      employeeName: 'Rajesh Kumar',
      mobileNo: '9876543210',
      wardId: '1',
      wardName: 'Ward 01 - Mallital',
      workingDays: 26,
      present: 22,
      absent: 1,
      leave: 2,
      unknownDays: 1,
    ),
    SummaryReportModel(
      srNo: 2,
      employeeId: 'E02',
      employeeName: 'Sunita Devi',
      mobileNo: '9876543211',
      wardId: '1',
      wardName: 'Ward 01 - Mallital',
      workingDays: 26,
      present: 24,
      absent: 0,
      leave: 2,
      unknownDays: 0,
    ),
    SummaryReportModel(
      srNo: 3,
      employeeId: 'E03',
      employeeName: 'Amit Verma',
      mobileNo: '9876543212',
      wardId: '2',
      wardName: 'Ward 02 - Tallital',
      workingDays: 26,
      present: 20,
      absent: 3,
      leave: 1,
      unknownDays: 2,
    ),
    SummaryReportModel(
      srNo: 4,
      employeeId: 'E04',
      employeeName: 'Priya Rawat',
      mobileNo: '9876543213',
      wardId: '2',
      wardName: 'Ward 02 - Tallital',
      workingDays: 26,
      present: 25,
      absent: 0,
      leave: 1,
      unknownDays: 0,
    ),
    SummaryReportModel(
      srNo: 5,
      employeeId: 'E05',
      employeeName: 'Manoj Bisht',
      mobileNo: '9876543214',
      wardId: '3',
      wardName: 'Ward 03 - Rajpur',
      workingDays: 26,
      present: 21,
      absent: 2,
      leave: 2,
      unknownDays: 1,
    ),
    SummaryReportModel(
      srNo: 6,
      employeeId: 'E06',
      employeeName: 'Kavita Negi',
      mobileNo: '9876543215',
      wardId: '4',
      wardName: 'Ward 04 - Jakhan',
      workingDays: 26,
      present: 23,
      absent: 1,
      leave: 1,
      unknownDays: 1,
    ),
  ];

  static const List<SummaryReportModel> defaultParkingSummaryRecords =
      <SummaryReportModel>[
    SummaryReportModel(
      srNo: 1,
      employeeId: 'P01',
      employeeName: 'Ramesh Chandra',
      mobileNo: '9876501234',
      wardId: 'P1',
      wardName: 'Parking 01 - Haldwani',
      workingDays: 26,
      present: 24,
      absent: 1,
      leave: 1,
      unknownDays: 0,
    ),
    SummaryReportModel(
      srNo: 2,
      employeeId: 'P02',
      employeeName: 'Deepak Joshi',
      mobileNo: '9876501235',
      wardId: 'P1',
      wardName: 'Parking 01 - Haldwani',
      workingDays: 26,
      present: 22,
      absent: 2,
      leave: 1,
      unknownDays: 1,
    ),
    SummaryReportModel(
      srNo: 3,
      employeeId: 'P03',
      employeeName: 'Meena Pant',
      mobileNo: '9876501236',
      wardId: 'P2',
      wardName: 'Parking 02 - Kathgodam',
      workingDays: 26,
      present: 25,
      absent: 0,
      leave: 1,
      unknownDays: 0,
    ),
    SummaryReportModel(
      srNo: 4,
      employeeId: 'P04',
      employeeName: 'Suresh Arya',
      mobileNo: '9876501237',
      wardId: 'P3',
      wardName: 'Parking 03 - Nainital',
      workingDays: 26,
      present: 19,
      absent: 3,
      leave: 2,
      unknownDays: 2,
    ),
    SummaryReportModel(
      srNo: 5,
      employeeId: 'P05',
      employeeName: 'Geeta Tiwari',
      mobileNo: '9876501238',
      wardId: 'P4',
      wardName: 'Parking 04 - Almora',
      workingDays: 26,
      present: 23,
      absent: 1,
      leave: 1,
      unknownDays: 1,
    ),
  ];
}
