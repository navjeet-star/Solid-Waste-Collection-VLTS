import 'dart:convert';


UlbMasterModel ulbMasterModelFromJson(String str) => UlbMasterModel.fromJson(json.decode(str));
String ulbMasterModelToJson(UlbMasterModel data) => json.encode(data.toJson());
class UlbMasterModel {
  UlbMasterModel({
      bool? isHeader, 
      String? uLBId, 
      String? uLBName, 
      String? uLBNameLocal, 
      String? uLBType, 
      String? uLBTypeID, 
      String? uLBTypeLocal,}){
    _isHeader = isHeader;
    _uLBId = uLBId;
    _uLBName = uLBName;
    _uLBNameLocal = uLBNameLocal;
    _uLBType = uLBType;
    _uLBTypeID = uLBTypeID;
    _uLBTypeLocal = uLBTypeLocal;
}

  UlbMasterModel.fromJson(dynamic json) {
    _isHeader = json['IsHeader'];
    _uLBId = json['ULBId'];
    _uLBName = json['ULBName'];
    _uLBNameLocal = json['ULBNameLocal'];
    _uLBType = json['ULBType'];
    _uLBTypeID = json['ULBTypeID'];
    _uLBTypeLocal = json['ULBTypeLocal'];
  }
  bool? _isHeader;
  String? _uLBId;
  String? _uLBName;
  String? _uLBNameLocal;
  String? _uLBType;
  String? _uLBTypeID;
  String? _uLBTypeLocal;
UlbMasterModel copyWith({  bool? isHeader,
  String? uLBId,
  String? uLBName,
  String? uLBNameLocal,
  String? uLBType,
  String? uLBTypeID,
  String? uLBTypeLocal,
}) => UlbMasterModel(  isHeader: isHeader ?? _isHeader,
  uLBId: uLBId ?? _uLBId,
  uLBName: uLBName ?? _uLBName,
  uLBNameLocal: uLBNameLocal ?? _uLBNameLocal,
  uLBType: uLBType ?? _uLBType,
  uLBTypeID: uLBTypeID ?? _uLBTypeID,
  uLBTypeLocal: uLBTypeLocal ?? _uLBTypeLocal,
);
  bool? get isHeader => _isHeader;
  String? get uLBId => _uLBId;
  String? get uLBName => _uLBName;
  String? get uLBNameLocal => _uLBNameLocal;
  String? get uLBType => _uLBType;
  String? get uLBTypeID => _uLBTypeID;
  String? get uLBTypeLocal => _uLBTypeLocal;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['IsHeader'] = _isHeader;
    map['ULBId'] = _uLBId;
    map['ULBName'] = _uLBName;
    map['ULBNameLocal'] = _uLBNameLocal;
    map['ULBType'] = _uLBType;
    map['ULBTypeID'] = _uLBTypeID;
    map['ULBTypeLocal'] = _uLBTypeLocal;
    return map;
  }
  static List<UlbMasterModel> get sampleList => [
    UlbMasterModel(
      uLBId: '248449',
      uLBName: 'Almora',
      uLBNameLocal: 'अल्मोडा',
      uLBType: 'Nagar Nigam',
      uLBTypeID: '4',
      uLBTypeLocal: 'नगर निगम',
    ),
    UlbMasterModel(
      uLBId: '248430',
      uLBName: 'Dehradun',
      uLBNameLocal: 'देहरादून',
      uLBType: 'Nagar Nigam',
      uLBTypeID: '4',
      uLBTypeLocal: 'नगर निगम',
    ),
    UlbMasterModel(
      uLBId: '248459',
      uLBName: 'Haldwani',
      uLBNameLocal: 'हल्दवानी',
      uLBType: 'Nagar Nigam',
      uLBTypeID: '4',
      uLBTypeLocal: 'नगर निगम',
    ),
    UlbMasterModel(
      uLBId: '248485',
      uLBName: 'Haridwar',
      uLBNameLocal: 'हरिद्वार',
      uLBType: 'Nagar Nigam',
      uLBTypeID: '4',
      uLBTypeLocal: 'नगर निगम',
    ),
    UlbMasterModel(
      uLBId: '248447',
      uLBName: 'Bageshwar',
      uLBNameLocal: 'Bageshwar',
      uLBType: 'Nagar Palika',
      uLBTypeID: '5',
      uLBTypeLocal: 'नगर पालिका',
    ),
    UlbMasterModel(
      uLBId: '248467',
      uLBName: 'Bajpur',
      uLBNameLocal: 'Bajpur',
      uLBType: 'Nagar Palika',
      uLBTypeID: '5',
      uLBTypeLocal: 'नगर पालिका',
    ),
    UlbMasterModel(
      uLBId: '248410',
      uLBName: 'Barahat-Uttarkashi',
      uLBNameLocal: 'Barahat-Uttarkashi',
      uLBType: 'Nagar Palika',
      uLBTypeID: '5',
      uLBTypeLocal: 'नगर पालिका',
    ),
    UlbMasterModel(
      uLBId: '262902',
      uLBName: 'Augustmuni',
      uLBNameLocal: 'Augustmuni',
      uLBType: 'Nagar Panchayat',
      uLBTypeID: '7',
      uLBTypeLocal: 'नगर पंचायत',
    ),
    UlbMasterModel(
      uLBId: '248412',
      uLBName: 'Badrinathpuri',
      uLBNameLocal: 'Badrinathpuri',
      uLBType: 'Nagar Panchayat',
      uLBTypeID: '7',
      uLBTypeLocal: 'नगर पंचायत',
    ),
    UlbMasterModel(
      uLBId: '262922',
      uLBName: 'Banbasa',
      uLBNameLocal: 'Banbasa',
      uLBType: 'Nagar Panchayat',
      uLBTypeID: '7',
      uLBTypeLocal: 'नगर पंचायत',
    ),
  ];

}