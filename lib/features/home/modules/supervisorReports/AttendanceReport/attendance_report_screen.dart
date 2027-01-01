import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/AttendanceReport/attendance_report_tab_content.dart';
import 'package:vlts_swc/features/home/viewModels/attendance_view_model.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_tab_bar.dart';

class AttendanceReportScreen extends StatefulWidget {
  const AttendanceReportScreen({super.key});

  @override
  State<AttendanceReportScreen> createState() => _AttendanceReportScreenState();
}

class _AttendanceReportScreenState extends State<AttendanceReportScreen> {
  late final AttendanceViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = Get.isRegistered<AttendanceViewModel>()
        ? Get.find<AttendanceViewModel>()
        : Get.put(AttendanceViewModel());

    _setActiveTab(0, force: true);
    _viewModel.fetchParkingList();
  }

  void _setActiveTab(int index, {bool force = false}) {
    if (!force && _viewModel.activeTabIndex.value == index) return;
    _viewModel.activeTabIndex.value = index;
    _viewModel.selectedWardId.value = '';
    _viewModel.selectedParkingId.value = '';
    _viewModel.searchQuery.value = '';
    if (index == 0) {
      _viewModel.fetchWardList();
      _viewModel.fetchAttendanceReport(wardId: '');
    } else {
      _viewModel.fetchParkingList();
      _viewModel.fetchAttendanceReport(parkingId: '');
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: strings.attendanceReport,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: Obx(() {
          final hasParking = _viewModel.hasParking;
          final tabContent = AttendanceReportTabContent(viewModel: _viewModel);

          return DefaultTabController(
            key: ValueKey(hasParking),
            length: hasParking ? 2 : 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CommonTabBar(
                  margin: const EdgeInsets.fromLTRB(16, 6, 16, 4),
                  onTap: _setActiveTab,
                  items: [
                    CommonTabItem(
                      label: strings.wards,
                      icon: Icons.location_city_rounded,
                    ),
                    if (hasParking)
                      CommonTabItem(
                        label: strings.parking,
                        icon: Icons.local_parking_rounded,
                      ),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      tabContent,
                      if (hasParking) tabContent,
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
