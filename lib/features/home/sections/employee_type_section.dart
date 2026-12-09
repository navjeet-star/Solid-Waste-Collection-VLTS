import 'package:flutter/material.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/widgets/dashboard_section_header.dart';
import 'package:vlts_swc/models/DashboardModel.dart';
import 'package:vlts_swc/models/Items.dart';
import 'package:vlts_swc/widgets/common_stat_card.dart';

/// Renders `type_id = 3` (Employee Type) in a horizontal list using [CommonStatCard].
class EmployeeTypeSection extends StatelessWidget {
  final DashboardModel section;

  const EmployeeTypeSection({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    final items = section.items ?? const <Items>[];
    if (items.isEmpty) return const SizedBox.shrink();
    final colorScheme = Theme.of(context).colorScheme;
    var header = section.header?.trim()??"";

    final accents = [
      colorScheme.blue,
      colorScheme.green,
      colorScheme.red,
      colorScheme.yellow,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashboardSectionHeader(title: header),
        const SizedBox(height: 10),
        SizedBox(
          height: 112,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: 6),
            itemBuilder: (context, index) {
              final item = items[index];
              final accent = accents[index % accents.length];
              return CommonStatCard(
                width: 96,
                item: item,
                accentColor: accent,
                onTap: () {},
              );
            },
          ),
        ),
      ],
    );
  }
}
