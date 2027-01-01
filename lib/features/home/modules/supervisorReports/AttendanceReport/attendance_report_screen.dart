import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/AttendanceReport/attendance_report_tab_content.dart';
import 'package:vlts_swc/models/EmployeDetails.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_tab_bar.dart';

import '../../../viewModels/attendance_view_model.dart';


class AttendanceReportScreen extends StatefulWidget {
  const AttendanceReportScreen({super.key});

  @override
  State<AttendanceReportScreen> createState() => _AttendanceReportScreenState();
}

class _AttendanceReportScreenState extends State<AttendanceReportScreen> {
  late final AttendanceViewModel _viewModel;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _viewModel = Get.isRegistered<AttendanceViewModel>()
        ? Get.find<AttendanceViewModel>()
        : Get.put(AttendanceViewModel());

    _setActiveTab(0, force: true);
    _viewModel.fetchParkingList();
  }

  //for the first time
  void _setActiveTab(int index, {bool force = false}) {
    if (!force && _viewModel.activeTabIndex.value == index) return;
    _viewModel.activeTabIndex.value = index;
    _viewModel.selectedWardId.value = '';
    _viewModel.selectedParkingId.value = '';
    _searchController.clear();
    _viewModel.searchQuery.value = '';
    _loadDropdownOptions(index);
    selectWardOrParking('');
  }

  Future<void> _loadDropdownOptions(int tabIndex) async {
    if (tabIndex == 0) {
      await _viewModel.fetchWardList();
    } else {
      await _viewModel.fetchParkingList();
    }
  }

  //when ward and parking selected
  void selectWardOrParking(String? id) {
    if (_viewModel.activeTabIndex.value == 0) {
      _viewModel.selectedWardId.value = id ?? '';
      _viewModel.fetchAttendanceReport(
        fromDate: _viewModel.startDate.value,
        toDate: _viewModel.startDate.value,
        wardId: _viewModel.selectedWardId.value,
      );
    } else {
      _viewModel.selectedParkingId.value = id ?? '';
      _viewModel.fetchAttendanceReport(
        fromDate: _viewModel.startDate.value,
        toDate: _viewModel.startDate.value,
        parkingId: _viewModel.selectedParkingId.value,
      );
    }
  }


  //when search is done
  void updateActiveSearchQuery(String query) {
    _viewModel.searchQuery.value = query;
  }

  List<EmployeDetails> get currentFilteredEmployees {
    final source = _viewModel.attendanceReportList;
    final query = _viewModel.searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return source.toList();
    return source
        .where(
          (employee) =>
              (employee.employeeName ?? '').toLowerCase().contains(query) ||
              (employee.mobileNumber ?? '').toLowerCase().contains(query) ||
              (employee.employeeId ?? '').toLowerCase().contains(query),
        )
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
          final tabContent = AttendanceReportTabContent(
            viewModel: _viewModel,
            searchController: _searchController,
            onFilterChanged: selectWardOrParking,
            onSearchChanged: updateActiveSearchQuery,
            onFetchPressed: () => selectWardOrParking(
              _viewModel.activeTabIndex.value == 0
                  ? _viewModel.selectedWardId.value
                  : _viewModel.selectedParkingId.value,
            ),
            filteredEmployeesBuilder: () => currentFilteredEmployees,
          );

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
