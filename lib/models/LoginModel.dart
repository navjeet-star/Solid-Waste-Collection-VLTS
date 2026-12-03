import 'dart:convert';

import 'package:vlts_swc/core/network/base_api_response.dart';

import 'ProfileDetail.dart';
import 'Tokens.dart';

/// Status : 200
/// Message : "User authenticated successfully."
/// Tokens : {"AccessToken":"...","RefreshToken":"..."}
/// ProfileDetail : {...}

LoginModel loginModelFromJson(String str) =>
    LoginModel.fromJson(json.decode(str));
String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel extends BaseApiResponse {
  final Tokens? _tokens;
  final ProfileDetail? _profileDetail;

  const LoginModel({
    super.status,
    super.message,
    Tokens? tokens,
    ProfileDetail? profileDetail,
  })  : _tokens = tokens,
        _profileDetail = profileDetail;

  factory LoginModel.fromJson(dynamic json) {
    final rawStatus = json['Status'] ?? json['status'];
    final parsedStatus = rawStatus is int
        ? rawStatus
        : int.tryParse(rawStatus?.toString() ?? '');
    return LoginModel(
      status: parsedStatus,
      message: json['Message']?.toString() ?? json['message']?.toString(),
      tokens: json['Tokens'] != null ? Tokens.fromJson(json['Tokens']) : null,
      profileDetail: json['ProfileDetail'] != null
          ? ProfileDetail.fromJson(json['ProfileDetail'])
          : null,
    );
  }

  LoginModel copyWith({
    int? status,
    String? message,
    Tokens? tokens,
    ProfileDetail? profileDetail,
  }) =>
      LoginModel(
        status: status ?? this.status,
        message: message ?? this.message,
        tokens: tokens ?? _tokens,
        profileDetail: profileDetail ?? _profileDetail,
      );

  Tokens? get tokens => _tokens;
  ProfileDetail? get profileDetail => _profileDetail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Status'] = status;
    map['Message'] = message;
    if (_tokens != null) {
      map['Tokens'] = _tokens.toJson();
    }
    if (_profileDetail != null) {
      map['ProfileDetail'] = _profileDetail.toJson();
    }
    return map;
  }

  @override
  List<Object?> get props => [...super.props, _tokens, _profileDetail];
}
