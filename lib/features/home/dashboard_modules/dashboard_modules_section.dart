import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/app/routes/app_pages.dart';
import 'package:vlts_swc/common_utils/common_constants.dart';
import 'package:vlts_swc/common_utils/generic_grid_view.dart';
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
    final header = section.header?.trim() ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DashboardSectionHeader(title: header),
        const SizedBox(height: 10),
        GenericGridView<Items>(
          items: items,
          childAspectRatio: 1.5,
          itemBuilder: (context, item, index) {
            return DashboardCardItem(
              item: item,
              onTap: () {
                if (item.id == CommonConstants.typeAttendance) {
                  Get.toNamed(Routes.attendance);
                }else if (item.id == CommonConstants.typeUlbwiseReport) {
                  Get.toNamed(Routes.ulb_wise_Report);
                }else if (item.id == CommonConstants.typeUlbwiseProgressReport) {
                  Get.toNamed(Routes.ulb_progress_Report);
                }else if (item.id == CommonConstants.typeSwachhtaAppComplaints) {
                  Get.toNamed(Routes.complaints);
                }else if (item.id == CommonConstants.typeMarkAttendance) {
                  Get.toNamed(Routes.mark_attendance);
                }else if (item.id == CommonConstants.typeAttendanceReport) {
                  Get.toNamed(Routes.attendanceReport);
                }else if (item.id == CommonConstants.typeSummaryReport) {
                  Get.toNamed(Routes.summaryReport);
                }else if (item.id == CommonConstants.typeVehicleLoadReport) {
                  Get.toNamed(Routes.vehicleLoadSummaryReport);
                }else if (item.id == CommonConstants.typeDumpingZone) {
                  //Get.toNamed(Routes.vehicleLoadSummaryReport);
                }else if (item.id == CommonConstants.typeRoadSweepingInspection) {
                  //Get.toNamed(Routes.vehicleLoadSummaryReport);
                }else if (item.id == CommonConstants.typeRoadSweepingInspection) {
                  //Get.toNamed(Routes.vehicleLoadSummaryReport);
                }else if (item.id == CommonConstants.typeDailyReporting) {
                  Get.toNamed(Routes.dailyReporting);
                }else if (item.id == CommonConstants.typeVehicleLoadEntry) {
                  Get.toNamed(Routes.vehicleLoadEntry);
                }
              },
            );
          },
        ),
      ],
    );
  }
}
