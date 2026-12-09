import 'Items.dart';
import 'dart:convert';

/// header : "Dashboard Summary"
/// type_id : 1
/// items : [{"name":"Total ULB(s)","count":107,"icon":"location_city"},{"name":"Total Wards","count":1260,"icon":"map"},{"name":"Registered Fleet","count":812,"icon":"truck"}]

DashboardModel dashboardModelFromJson(String str) => DashboardModel.fromJson(json.decode(str));
String dashboardModelToJson(DashboardModel data) => json.encode(data.toJson());
class DashboardModel {
  DashboardModel({
      String? header, 
      num? typeId, 
      List<Items>? items,}){
    _header = header;
    _typeId = typeId;
    _items = items;
}

  DashboardModel.fromJson(dynamic json) {
    if (json is! Map) return;
    _header = json['header']?.toString();
    final rawTypeId = json['type_id'];
    _typeId = rawTypeId is num
        ? rawTypeId
        : num.tryParse(rawTypeId?.toString() ?? '');
    final rawItems = json['items'];
    if (rawItems is List) {
      _items = rawItems
          .where((v) => v != null)
          .map((v) => Items.fromJson(v))
          .toList();
    }
  }
  String? _header;
  num? _typeId;
  List<Items>? _items;
DashboardModel copyWith({  String? header,
  num? typeId,
  List<Items>? items,
}) => DashboardModel(  header: header ?? _header,
  typeId: typeId ?? _typeId,
  items: items ?? _items,
);
  String? get header => _header;
  num? get typeId => _typeId;
  List<Items>? get items => _items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['header'] = _header;
    map['type_id'] = _typeId;
    if (_items != null) {
      map['items'] = _items?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}