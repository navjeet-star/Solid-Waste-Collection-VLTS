import 'dart:convert';

/// is_header : true
/// ulb_id : ""
/// ulb_name : ""
/// ulb_name_local : ""
/// ulb_type : "Nagar Nigam"
/// ulb_type_id : "4"
/// ulb_type_local : "नगर निगम"

UlbMasterModel ulbMasterModelFromJson(String str) => UlbMasterModel.fromJson(json.decode(str));
String ulbMasterModelToJson(UlbMasterModel data) => json.encode(data.toJson());
class UlbMasterModel {
  UlbMasterModel({
      bool? isHeader, 
      String? ulbId, 
      String? ulbName, 
      String? ulbNameLocal, 
      String? ulbType, 
      String? ulbTypeId, 
      String? ulbTypeLocal,}){
    _isHeader = isHeader;
    _ulbId = ulbId;
    _ulbName = ulbName;
    _ulbNameLocal = ulbNameLocal;
    _ulbType = ulbType;
    _ulbTypeId = ulbTypeId;
    _ulbTypeLocal = ulbTypeLocal;
}

  UlbMasterModel.fromJson(dynamic json) {
    _isHeader = json['is_header'];
    _ulbId = json['ulb_id'];
    _ulbName = json['ulb_name'];
    _ulbNameLocal = json['ulb_name_local'];
    _ulbType = json['ulb_type'];
    _ulbTypeId = json['ulb_type_id'];
    _ulbTypeLocal = json['ulb_type_local'];
  }
  bool? _isHeader;
  String? _ulbId;
  String? _ulbName;
  String? _ulbNameLocal;
  String? _ulbType;
  String? _ulbTypeId;
  String? _ulbTypeLocal;
UlbMasterModel copyWith({  bool? isHeader,
  String? ulbId,
  String? ulbName,
  String? ulbNameLocal,
  String? ulbType,
  String? ulbTypeId,
  String? ulbTypeLocal,
}) => UlbMasterModel(  isHeader: isHeader ?? _isHeader,
  ulbId: ulbId ?? _ulbId,
  ulbName: ulbName ?? _ulbName,
  ulbNameLocal: ulbNameLocal ?? _ulbNameLocal,
  ulbType: ulbType ?? _ulbType,
  ulbTypeId: ulbTypeId ?? _ulbTypeId,
  ulbTypeLocal: ulbTypeLocal ?? _ulbTypeLocal,
);
  bool? get isHeader => _isHeader;
  String? get ulbId => _ulbId;
  String? get ulbName => _ulbName;
  String? get ulbNameLocal => _ulbNameLocal;
  String? get ulbType => _ulbType;
  String? get ulbTypeId => _ulbTypeId;
  String? get ulbTypeLocal => _ulbTypeLocal;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['is_header'] = _isHeader;
    map['ulb_id'] = _ulbId;
    map['ulb_name'] = _ulbName;
    map['ulb_name_local'] = _ulbNameLocal;
    map['ulb_type'] = _ulbType;
    map['ulb_type_id'] = _ulbTypeId;
    map['ulb_type_local'] = _ulbTypeLocal;
    return map;
  }

}