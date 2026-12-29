/// Data model for a single Vehicle Load Summary Report record.
class VehicleLoadReportModel {
  final String ulb;
  final List<String> wards;
  final String vehicleNo;
  final String loadType;
  final String place;
  final double grossWeightQtl;
  final double emptyWeightQtl;
  final double netWeightQtl;
  final String dateTime;

  const VehicleLoadReportModel({
    required this.ulb,
    required this.wards,
    required this.vehicleNo,
    required this.loadType,
    required this.place,
    required this.grossWeightQtl,
    required this.emptyWeightQtl,
    required this.netWeightQtl,
    required this.dateTime,
  });

  factory VehicleLoadReportModel.fromJson(Map<String, dynamic> json) {
    final gross = _parseDouble(json['gross_weight_qtl']);
    final empty = _parseDouble(json['empty_weight_qtl']);
    final net = json['net_weight_qtl'] != null
        ? _parseDouble(json['net_weight_qtl'])
        : (gross - empty).clamp(0.0, double.infinity).toDouble();

    final rawWards = json['wards'];
    final parsedWards = rawWards is List
        ? rawWards.map((w) => w.toString()).toList()
        : rawWards != null
            ? rawWards
                .toString()
                .split(',')
                .map((s) => s.trim())
                .where((s) => s.isNotEmpty)
                .toList()
            : <String>[];

    return VehicleLoadReportModel(
      ulb: (json['ulb'] ?? '').toString(),
      wards: parsedWards,
      vehicleNo: (json['vehicle_no'] ?? '').toString(),
      loadType: (json['load_type'] ?? '').toString(),
      place: (json['place'] ?? '').toString(),
      grossWeightQtl: gross,
      emptyWeightQtl: empty,
      netWeightQtl: net,
      dateTime: (json['date_time'] ?? '').toString(),
    );
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString().trim()) ?? 0.0;
  }

  static const List<VehicleLoadReportModel> sampleRecords =
      <VehicleLoadReportModel>[
    VehicleLoadReportModel(
      ulb: 'Nagar Nigam Almora',
      wards: ['Ward 01 - Mallital', 'Ward 02 - Tallital'],
      vehicleNo: 'UK04CA1021',
      loadType: 'Wet Waste',
      place: 'Transfer Station - Haldwani',
      grossWeightQtl: 42.50,
      emptyWeightQtl: 18.20,
      netWeightQtl: 24.30,
      dateTime: '29 Dec 2026, 09:15 AM',
    ),
    VehicleLoadReportModel(
      ulb: 'Nagar Nigam Almora',
      wards: ['Ward 03 - Rajpur'],
      vehicleNo: 'UK04CA1022',
      loadType: 'Dry Waste',
      place: 'MRF Center - Nainital',
      grossWeightQtl: 36.80,
      emptyWeightQtl: 16.50,
      netWeightQtl: 20.30,
      dateTime: '29 Dec 2026, 10:40 AM',
    ),
    VehicleLoadReportModel(
      ulb: 'Nagar Nigam Almora',
      wards: ['Ward 02 - Tallital', 'Ward 04 - Jakhan'],
      vehicleNo: 'UK07GA4412',
      loadType: 'Mixed Waste',
      place: 'Landfill Site - Kathgodam',
      grossWeightQtl: 51.00,
      emptyWeightQtl: 21.00,
      netWeightQtl: 30.00,
      dateTime: '29 Dec 2026, 11:55 AM',
    ),
  ];
}
