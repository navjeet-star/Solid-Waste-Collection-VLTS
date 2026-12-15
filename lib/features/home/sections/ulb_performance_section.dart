import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/app/routes/app_pages.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/home/items/ulb_progress_card_item.dart';
import 'package:vlts_swc/features/home/widgets/dashboard_section_header.dart';
import 'package:vlts_swc/models/DashboardModel.dart';
import 'package:vlts_swc/models/Items.dart';
import 'package:vlts_swc/models/UlbDetailsModel.dart';

/// Renders `type_id = 5` (ULB Performance) in a vertical list using [UlbProgressListItem].
class UlbPerformanceSection extends StatelessWidget {
  final DashboardModel section;

  const UlbPerformanceSection({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    final items = (section.items ?? const <Items>[])
        .map((item) => UlbDetailsModel.fromJson(item.toJson()))
        .toList();
    if (items.isEmpty) return const SizedBox.shrink();

    final strings = context.l10n;
    var header = section.header?.trim()??"";


    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashboardSectionHeader(
          title: header,
          actionLabel: strings.viewAll,
          onActionTap: () => Get.toNamed(Routes.ulb_progress_Report),
        ),
        const SizedBox(height: 12),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: items.length,
          itemBuilder: (context, index) {
            final ulb = items[index];
            return UlbProgressListItem(
              item: ulb,
              rank: index + 1,
              onTap: () => Get.toNamed(
                Routes.ulb_progress_Report,
                arguments: ulb,
              ),
            );
          },
        ),
      ],
    );
  }
}
