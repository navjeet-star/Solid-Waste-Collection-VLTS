import 'dart:convert';

/// AccessToken : "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1bmlxdWVfbmFtZSI6InN1cGVyLWFkbWluIiwicm9sZSI6IlVzZXIiLCJuYmYiOjE3OTYyODI1NDEsImV4cCI6MTc5NjI4NjE0MSwiaWF0IjoxNzk2MjgyNTQxfQ.fhcOG-OeRBPwRqoffrP0qdkOLd-h6IFIN4WIdtYvpps"
/// RefreshToken : "6a638991-6a7d-4e0d-9dc0-ff61bcc42531"

Tokens tokensFromJson(String str) => Tokens.fromJson(json.decode(str));
String tokensToJson(Tokens data) => json.encode(data.toJson());
class Tokens {
  Tokens({
      String? accessToken, 
      String? refreshToken,}){
    _accessToken = accessToken;
    _refreshToken = refreshToken;
}

  Tokens.fromJson(dynamic json) {
    if (json is! Map) return;
    _accessToken = json['access_token'];
    _refreshToken = json['refresh_token'];
  }
  String? _accessToken;
  String? _refreshToken;
Tokens copyWith({  String? accessToken,
  String? refreshToken,
}) => Tokens(  accessToken: accessToken ?? _accessToken,
  refreshToken: refreshToken ?? _refreshToken,
);
  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['access_token'] = _accessToken;
    map['refresh_token'] = _refreshToken;
    return map;
  }

}