import 'dart:convert';

/// id : 1
/// name : "Total ULB(s)"
/// count : 107
/// icon : "location_city"
/// details : {}

Items itemsFromJson(String str) => Items.fromJson(json.decode(str));
String itemsToJson(Items data) => json.encode(data.toJson());

class Items {
  Items({
    dynamic id,
    String? name,
    num? count,
    String? icon,
    Map<String, dynamic>? details,
  })  : _id = id,
        _name = name,
        _count = count,
        _icon = icon,
        _details = details;

  Items.fromJson(dynamic json) {
    if (json is! Map) return;
    _id = json['id'];
    _name = json['name']?.toString();
    final rawCount = json['count'];
    _count = rawCount is num ? rawCount : num.tryParse(rawCount?.toString() ?? '');
    _icon = json['icon']?.toString();
    final rawDetails = json['details'];
    _details = rawDetails is Map<String, dynamic>
        ? rawDetails
        : (rawDetails is Map ? Map<String, dynamic>.from(rawDetails) : null);
  }

  dynamic _id;
  String? _name;
  num? _count;
  String? _icon;
  Map<String, dynamic>? _details;

  Items copyWith({
    dynamic id,
    String? name,
    num? count,
    String? icon,
    Map<String, dynamic>? details,
  }) =>
      Items(
        id: id ?? _id,
        name: name ?? _name,
        count: count ?? _count,
        icon: icon ?? _icon,
        details: details ?? _details,
      );

  dynamic get id => _id;
  String? get name => _name;
  num? get count => _count;
  String? get icon => _icon;
  Map<String, dynamic>? get details => _details;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_id != null) {
      map['id'] = _id;
    }
    map['name'] = _name;
    map['count'] = _count;
    map['icon'] = _icon;
    if (_details != null) {
      map['details'] = _details;
    }
    return map;
  }
}
