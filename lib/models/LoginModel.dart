import 'dart:convert';

import 'package:vlts_swc/core/network/base_api_response.dart';
import 'package:vlts_swc/extensions/Extensions.dart';
import 'package:vlts_swc/models/ProfileModel.dart';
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
  final ProfileModel? _profileDetail;

  const LoginModel({
    super.status,
    super.message,
    Tokens? tokens,
    ProfileModel? profileDetail,
  })  : _tokens = tokens,
        _profileDetail = profileDetail;

  factory LoginModel.fromJson(dynamic json) {
    final rawStatus = json['status'];
    final parsedStatus = rawStatus is int
        ? rawStatus
        : rawStatus?.toString().toIntOrNull();
    final rawTokens = json['tokens'];
    final rawProfile = json['profile_detail'];
    return LoginModel(
      status: parsedStatus,
      message: json['message']?.toString(),
      tokens: rawTokens is Map ? Tokens.fromJson(rawTokens) : null,
      profileDetail:
          rawProfile is Map ? ProfileModel.fromJson(rawProfile) : null,
    );
  }

  LoginModel copyWith({
    int? status,
    String? message,
    Tokens? tokens,
    ProfileModel? profileDetail,
  }) =>
      LoginModel(
        status: status ?? this.status,
        message: message ?? this.message,
        tokens: tokens ?? _tokens,
        profileDetail: profileDetail ?? _profileDetail,
      );

  Tokens? get tokens => _tokens;
  ProfileModel? get profileDetail => _profileDetail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (_tokens != null) {
      map['tokens'] = _tokens.toJson();
    }
    if (_profileDetail != null) {
      map['profile_detail'] = _profileDetail.toJson();
    }
    return map;
  }

  @override
  List<Object?> get props => [...super.props, _tokens, _profileDetail];
}
