import 'package:flutter/material.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/items/vehicle_stat_card.dart';
import 'package:vlts_swc/features/home/widgets/dashboard_section_header.dart';
import 'package:vlts_swc/models/DashboardModel.dart';
import 'package:vlts_swc/models/Items.dart';

/// Renders `type_id = 4` (Vehicle Type) in a horizontal list using [VehicleStatCard].
class VehicleTypeSection extends StatelessWidget {
  final DashboardModel section;

  const VehicleTypeSection({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    final items = section.items ?? const <Items>[];
    if (items.isEmpty) return const SizedBox.shrink();

    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final header = (section.header?.trim().isNotEmpty ?? false)
        ? section.header!.trim()
        : strings.vehicleType;

    final accents = [
      colorScheme.blue,
      colorScheme.green,
      colorScheme.yellow,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashboardSectionHeader(title: header),
        const SizedBox(height: 10),
        SizedBox(
          height: 136,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: 6),
            itemBuilder: (context, index) {
              final item = items[index];
              final label = item.name ?? '';
              final countText = '${item.count ?? 0}';
              final accent = accents[index % accents.length];

              return SizedBox(
                width: 116,
                child: VehicleStatCard(
                  item: item,
                  accentColor: accent,
                  onTap: () => CommonFunctions.showSnackBar(
                    context,
                    '$label: $countText',
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
