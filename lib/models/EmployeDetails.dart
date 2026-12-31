import 'dart:convert';

/// employee_id : "2147"
/// employee_name : "munni"
/// employee_name_hindi : ""
/// father_name : "bindar"
/// father_name_hindi : ""
/// relationship_type : ""
/// employee_type_id : "5"
/// employee_type : "Paryavaran Mitra(Sanitary Worker)"
/// mobile_number : "9536763752"
/// attendance_status : ""
/// ward_id : "7"
/// parking_id : ""
/// is_draft : false
/// is_final : false

EmployeDetails dataFromJson(String str) => EmployeDetails.fromJson(json.decode(str));
String dataToJson(EmployeDetails data) => json.encode(data.toJson());
class EmployeDetails {
  EmployeDetails({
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
      bool? isFinal,}){
    _employeeId = employeeId;
    _employeeName = employeeName;
    _employeeNameHindi = employeeNameHindi;
    _fatherName = fatherName;
    _fatherNameHindi = fatherNameHindi;
    _relationshipType = relationshipType;
    _employeeTypeId = employeeTypeId;
    _employeeType = employeeType;
    _mobileNumber = mobileNumber;
    _attendanceStatus = attendanceStatus;
    _wardId = wardId;
    _wardName = wardName;
    _parkingId = parkingId;
    _parkingName = parkingName;
    _isDraft = isDraft;
    _isFinal = isFinal;
}

  EmployeDetails.fromJson(dynamic json) {
    _employeeId = json['employee_id'];
    _employeeName = json['employee_name'];
    _employeeNameHindi = json['employee_name_hindi'];
    _fatherName = json['father_name'];
    _fatherNameHindi = json['father_name_hindi'];
    _relationshipType = json['relationship_type'];
    _employeeTypeId = json['employee_type_id'];
    _employeeType = json['employee_type'];
    _mobileNumber = json['mobile_number'];
    _attendanceStatus = json['attendance_status'];
    _wardId = json['ward_id'];
    _wardName = json['ward_name'];
    _parkingId = json['parking_id'];
    _parkingName = json['parking_name'];
    _isDraft = json['is_draft'];
    _isFinal = json['is_final'];
  }
  String? _employeeId;
  String? _employeeName;
  String? _employeeNameHindi;
  String? _fatherName;
  String? _fatherNameHindi;
  String? _relationshipType;
  String? _employeeTypeId;
  String? _employeeType;
  String? _mobileNumber;
  String? _attendanceStatus;
  String? _wardId;
  String? _wardName;
  String? _parkingId;
  String? _parkingName;
  bool? _isDraft;
  bool? _isFinal;
EmployeDetails copyWith({  String? employeeId,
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
}) => EmployeDetails(  employeeId: employeeId ?? _employeeId,
  employeeName: employeeName ?? _employeeName,
  employeeNameHindi: employeeNameHindi ?? _employeeNameHindi,
  fatherName: fatherName ?? _fatherName,
  fatherNameHindi: fatherNameHindi ?? _fatherNameHindi,
  relationshipType: relationshipType ?? _relationshipType,
  employeeTypeId: employeeTypeId ?? _employeeTypeId,
  employeeType: employeeType ?? _employeeType,
  mobileNumber: mobileNumber ?? _mobileNumber,
  attendanceStatus: attendanceStatus ?? _attendanceStatus,
  wardId: wardId ?? _wardId,
  wardName: wardName ?? _wardName,
  parkingId: parkingId ?? _parkingId,
  parkingName: parkingName ?? _parkingName,
  isDraft: isDraft ?? _isDraft,
  isFinal: isFinal ?? _isFinal,
);
  String? get employeeId => _employeeId;
  String? get employeeName => _employeeName;
  String? get employeeNameHindi => _employeeNameHindi;
  String? get fatherName => _fatherName;
  String? get fatherNameHindi => _fatherNameHindi;
  String? get relationshipType => _relationshipType;
  String? get employeeTypeId => _employeeTypeId;
  String? get employeeType => _employeeType;
  String? get mobileNumber => _mobileNumber;
  String? get attendanceStatus => _attendanceStatus;
  String? get wardId => _wardId;
  String? get wardName => _wardName;
  String? get parkingId => _parkingId;
  String? get parkingName => _parkingName;
  bool? get isDraft => _isDraft;
  bool? get isFinal => _isFinal;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['employee_id'] = _employeeId;
    map['employee_name'] = _employeeName;
    map['employee_name_hindi'] = _employeeNameHindi;
    map['father_name'] = _fatherName;
    map['father_name_hindi'] = _fatherNameHindi;
    map['relationship_type'] = _relationshipType;
    map['employee_type_id'] = _employeeTypeId;
    map['employee_type'] = _employeeType;
    map['mobile_number'] = _mobileNumber;
    map['attendance_status'] = _attendanceStatus;
    map['ward_id'] = _wardId;
    map['ward_name'] = _wardName;
    map['parking_id'] = _parkingId;
    map['parking_name'] = _parkingName;
    map['is_draft'] = _isDraft;
    map['is_final'] = _isFinal;
    return map;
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