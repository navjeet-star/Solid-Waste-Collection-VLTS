import 'package:flutter/material.dart';
import 'package:vlts_swc/common_utils/generic_grid_view.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/home/items/dashboard_card_item.dart';
import 'package:vlts_swc/features/home/widgets/dashboard_section_header.dart';
import 'package:vlts_swc/models/DashboardModel.dart';
import 'package:vlts_swc/models/Items.dart';

/// Renders `type_id = 2` (Dashboard Modules) in a GridView using [DashboardCardItem].
class DashboardModulesSection extends StatelessWidget {
  final DashboardModel section;

  const DashboardModulesSection({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    final items = section.items ?? const <Items>[];
    if (items.isEmpty) return const SizedBox.shrink();
    var header = section.header?.trim() ?? "";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashboardSectionHeader(title: header),
        const SizedBox(height: 10),
        GenericGridView<Items>(
          items: items,
          childAspectRatio: 1.5,
          itemBuilder: (context, item, index) {
            return DashboardCardItem(item: item);
          },
        ),
      ],
    );
  }
}
