import 'dart:convert';

/// login_id : "super-admin"
/// name : "Super Administrator"
/// mobile_no : "9999999999"
/// role_id : "1"
/// role_name : "Super Administrator"
/// user_level_id : "1"
/// user_level : "State Level"
/// district_id : ""
/// district : ""
/// ulb_id : "0"
/// ulb : ""
/// ward_id : "0"
/// ward : ""
/// designation : "Super Administrator"
/// refresh_token : "9772f061-63b7-4dd2-bacd-78f6098ce15f"
/// refresh_token_creation_date_time : "12/9/2026 12:05:49 PM"
/// email_id : "superadmin12@gmail.com"
/// employee_id : ""

ProfileModel profileModelFromJson(String str) => ProfileModel.fromJson(json.decode(str));
String profileModelToJson(ProfileModel data) => json.encode(data.toJson());
class ProfileModel {
  ProfileModel({
      String? loginId, 
      String? name, 
      String? mobileNo, 
      String? roleId, 
      String? roleName, 
      String? userLevelId, 
      String? userLevel, 
      String? districtId, 
      String? district, 
      String? ulbId, 
      String? ulb, 
      String? wardId, 
      String? ward, 
      String? designation, 
      String? refreshToken, 
      String? refreshTokenCreationDateTime, 
      String? emailId, 
      String? employeeId,}){
    _loginId = loginId;
    _name = name;
    _mobileNo = mobileNo;
    _roleId = roleId;
    _roleName = roleName;
    _userLevelId = userLevelId;
    _userLevel = userLevel;
    _districtId = districtId;
    _district = district;
    _ulbId = ulbId;
    _ulb = ulb;
    _wardId = wardId;
    _ward = ward;
    _designation = designation;
    _refreshToken = refreshToken;
    _refreshTokenCreationDateTime = refreshTokenCreationDateTime;
    _emailId = emailId;
    _employeeId = employeeId;
}

  ProfileModel.fromJson(dynamic json) {
    _loginId = json['login_id'];
    _name = json['name'];
    _mobileNo = json['mobile_no'];
    _roleId = json['role_id'];
    _roleName = json['role_name'];
    _userLevelId = json['user_level_id'];
    _userLevel = json['user_level'];
    _districtId = json['district_id'];
    _district = json['district'];
    _ulbId = json['ulb_id'];
    _ulb = json['ulb'];
    _wardId = json['ward_id'];
    _ward = json['ward'];
    _designation = json['designation'];
    _refreshToken = json['refresh_token'];
    _refreshTokenCreationDateTime = json['refresh_token_creation_date_time'];
    _emailId = json['email_id'];
    _employeeId = json['employee_id'];
  }
  String? _loginId;
  String? _name;
  String? _mobileNo;
  String? _roleId;
  String? _roleName;
  String? _userLevelId;
  String? _userLevel;
  String? _districtId;
  String? _district;
  String? _ulbId;
  String? _ulb;
  String? _wardId;
  String? _ward;
  String? _designation;
  String? _refreshToken;
  String? _refreshTokenCreationDateTime;
  String? _emailId;
  String? _employeeId;
ProfileModel copyWith({  String? loginId,
  String? name,
  String? mobileNo,
  String? roleId,
  String? roleName,
  String? userLevelId,
  String? userLevel,
  String? districtId,
  String? district,
  String? ulbId,
  String? ulb,
  String? wardId,
  String? ward,
  String? designation,
  String? refreshToken,
  String? refreshTokenCreationDateTime,
  String? emailId,
  String? employeeId,
}) => ProfileModel(  loginId: loginId ?? _loginId,
  name: name ?? _name,
  mobileNo: mobileNo ?? _mobileNo,
  roleId: roleId ?? _roleId,
  roleName: roleName ?? _roleName,
  userLevelId: userLevelId ?? _userLevelId,
  userLevel: userLevel ?? _userLevel,
  districtId: districtId ?? _districtId,
  district: district ?? _district,
  ulbId: ulbId ?? _ulbId,
  ulb: ulb ?? _ulb,
  wardId: wardId ?? _wardId,
  ward: ward ?? _ward,
  designation: designation ?? _designation,
  refreshToken: refreshToken ?? _refreshToken,
  refreshTokenCreationDateTime: refreshTokenCreationDateTime ?? _refreshTokenCreationDateTime,
  emailId: emailId ?? _emailId,
  employeeId: employeeId ?? _employeeId,
);
  String? get loginId => _loginId;
  String? get name => _name;
  String? get mobileNo => _mobileNo;
  String? get roleId => _roleId;
  String? get roleName => _roleName;
  String? get userLevelId => _userLevelId;
  String? get userLevel => _userLevel;
  String? get districtId => _districtId;
  String? get district => _district;
  String? get ulbId => _ulbId;
  String? get ulb => _ulb;
  String? get wardId => _wardId;
  String? get ward => _ward;
  String? get designation => _designation;
  String? get refreshToken => _refreshToken;
  String? get refreshTokenCreationDateTime => _refreshTokenCreationDateTime;
  String? get emailId => _emailId;
  String? get employeeId => _employeeId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['login_id'] = _loginId;
    map['name'] = _name;
    map['mobile_no'] = _mobileNo;
    map['role_id'] = _roleId;
    map['role_name'] = _roleName;
    map['user_level_id'] = _userLevelId;
    map['user_level'] = _userLevel;
    map['district_id'] = _districtId;
    map['district'] = _district;
    map['ulb_id'] = _ulbId;
    map['ulb'] = _ulb;
    map['ward_id'] = _wardId;
    map['ward'] = _ward;
    map['designation'] = _designation;
    map['refresh_token'] = _refreshToken;
    map['refresh_token_creation_date_time'] = _refreshTokenCreationDateTime;
    map['email_id'] = _emailId;
    map['employee_id'] = _employeeId;
    return map;
  }

}