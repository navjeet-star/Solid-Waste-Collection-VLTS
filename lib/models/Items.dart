
import 'dart:convert';

/// id : 1
/// name : "Total ULB(s)"
/// count : 107
/// icon : "location_city"

Items itemsFromJson(String str) => Items.fromJson(json.decode(str));

String itemsToJson(Items data) => json.encode(data.toJson());

class Items {
  static final Expando<Map<String, dynamic>> _rawJsonExpando =
      Expando<Map<String, dynamic>>('items_raw_json');

  Items({
    dynamic id,
    String? name,
    num? count,
    String? icon,
  })  : _id = id,
        _name = name,
        _count = count,
        _icon = icon;

  static final List<Items> defaultWards = <Items>[
    Items(id: '', name: ''),
    Items(id: '1', name: 'Ward 01 - Mallital'),
    Items(id: '2', name: 'Ward 02 - Tallital'),
    Items(id: '3', name: 'Ward 03 - Rajpur'),
    Items(id: '4', name: 'Ward 04 - Jakhan'),
  ];

  static final List<Items> defaultParkings = <Items>[
    Items(id: '', name: ''),
    Items(id: 'P1', name: 'Parking 01 - Haldwani'),
    Items(id: 'P2', name: 'Parking 02 - Kathgodam'),
    Items(id: 'P3', name: 'Parking 03 - Nainital'),
    Items(id: 'P4', name: 'Parking 04 - Almora'),
  ];

  Items.fromJson(dynamic json) {
    if (json is! Map) return;

    _rawJsonExpando[this] = json is Map<String, dynamic>
        ? json
        : Map<String, dynamic>.from(json);

    _id = json['id'];
    _name = json['name']?.toString();

    final rawCount = json['count'];
    _count = rawCount is num
        ? rawCount
        : num.tryParse(rawCount?.toString() ?? '');

    _icon = json['icon']?.toString();
  }

  dynamic _id;
  String? _name;
  num? _count;
  String? _icon;

  Items copyWith({
    dynamic id,
    String? name,
    num? count,
    String? icon,
  }) =>
      Items(
        id: id ?? _id,
        name: name ?? _name,
        count: count ?? _count,
        icon: icon ?? _icon,
      );

  dynamic get id => _id;
  String? get name => _name;
  num? get count => _count;
  String? get icon => _icon;

  Map<String, dynamic> toJson() {
    final raw = _rawJsonExpando[this];
    if (raw != null) {
      return Map<String, dynamic>.from(raw);
    }

    final map = <String, dynamic>{};

    if (_id != null) {
      map['id'] = _id;
    }

    map['name'] = _name;
    map['count'] = _count;
    map['icon'] = _icon;

    return map;
  }
}
