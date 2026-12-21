/// Lightweight ward / parking option for dropdown filtering.
class WardOption {
  final String id;
  final String name;

  const WardOption({
    required this.id,
    required this.name,
  });

  static const List<WardOption> defaultWards = <WardOption>[
    WardOption(id: '', name: ''),
    WardOption(id: '1', name: 'Ward 01 - Mallital'),
    WardOption(id: '2', name: 'Ward 02 - Tallital'),
    WardOption(id: '3', name: 'Ward 03 - Rajpur'),
    WardOption(id: '4', name: 'Ward 04 - Jakhan'),
  ];

  static const List<WardOption> defaultParkings = <WardOption>[
    WardOption(id: '', name: ''),
    WardOption(id: 'P1', name: 'Parking 01 - Haldwani'),
    WardOption(id: 'P2', name: 'Parking 02 - Kathgodam'),
    WardOption(id: 'P3', name: 'Parking 03 - Nainital'),
    WardOption(id: 'P4', name: 'Parking 04 - Almora'),
  ];
}
