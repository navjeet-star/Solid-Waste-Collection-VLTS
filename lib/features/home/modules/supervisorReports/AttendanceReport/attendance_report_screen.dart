import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/AttendanceReport/attendance_report_tab_content.dart';
import 'package:vlts_swc/models/EmployeeAttendanceRecord.dart';
import 'package:vlts_swc/models/WardOption.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_tab_bar.dart';

/// MVVM ViewModel for [AttendanceReportScreen].
class AttendanceReportViewModel extends BaseViewModel {
  final RxInt activeTabIndex = 0.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedWardId = ''.obs;
  final RxString selectedParkingId = ''.obs;
  final Rx<DateTime> startDate = DateTime.now().obs;
  final Rx<DateTime> endDate = DateTime.now().obs;

  final RxList<WardOption> wards = WardOption.defaultWards.toList().obs;
  final RxList<WardOption> parkings = WardOption.defaultParkings.toList().obs;

  final RxList<EmployeeAttendanceRecord> _wardRecords =
      EmployeeAttendanceRecord.defaultWardEmployees.toList().obs;
  final RxList<EmployeeAttendanceRecord> _parkingRecords =
      EmployeeAttendanceRecord.defaultParkingEmployees.toList().obs;

  final RxList<EmployeeAttendanceRecord> reportRecords =
      <EmployeeAttendanceRecord>[].obs;

  @override
  void onInit() {
    super.onInit();
    _applyLocalData();
  }

  void setActiveTab(int index) {
    if (activeTabIndex.value == index) return;
    activeTabIndex.value = index;
    _applyLocalData();
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  void selectWardOrParking(String? id) {
    if (activeTabIndex.value == 0) {
      selectedWardId.value = id ?? '';
    } else {
      selectedParkingId.value = id ?? '';
    }
  }

  void updateStartDate(DateTime date) {
    startDate.value = date;
  }

  void updateEndDate(DateTime date) {
    endDate.value = date;
  }

  String get currentSelectedFilterId =>
      activeTabIndex.value == 0 ? selectedWardId.value : selectedParkingId.value;

  List<WardOption> get currentDropdownOptions =>
      activeTabIndex.value == 0 ? wards : parkings;

  List<EmployeeAttendanceRecord> get filteredRecords {
    final query = searchQuery.value.trim().toLowerCase();
    final selectedId = currentSelectedFilterId;
    return reportRecords.where((record) {
      final matchesFilter =
          selectedId.isEmpty || record.wardId == selectedId;
      if (!matchesFilter) return false;
      if (query.isEmpty) return true;
      return record.name.toLowerCase().contains(query) ||
          record.phone.toLowerCase().contains(query);
    }).toList();
  }

  void _applyLocalData() {
    final source =
        activeTabIndex.value == 0 ? _wardRecords : _parkingRecords;
    reportRecords.assignAll(source);
  }

  Future<void> fetchResults({required String invalidDateMessage}) async {
    final start = DateTime(
      startDate.value.year,
      startDate.value.month,
      startDate.value.day,
    );
    final end = DateTime(
      endDate.value.year,
      endDate.value.month,
      endDate.value.day,
    );
    if (end.isBefore(start)) {
      showToast(invalidDateMessage);
      return;
    }

    isLoading.value = true;
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _applyLocalData();
    isLoading.value = false;
  }
}

class AttendanceReportScreen extends StatefulWidget {
  const AttendanceReportScreen({super.key});

  @override
  State<AttendanceReportScreen> createState() => _AttendanceReportScreenState();
}

class _AttendanceReportScreenState extends State<AttendanceReportScreen>
    with SingleTickerProviderStateMixin {
  late final AttendanceReportViewModel _viewModel;
  late final TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _viewModel = Get.isRegistered<AttendanceReportViewModel>()
        ? Get.find<AttendanceReportViewModel>()
        : Get.put(AttendanceReportViewModel());
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (!_tabController.indexIsChanging) {
      _viewModel.setActiveTab(_tabController.index);
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // =========================================================
            // 1. Tab Bar: Wards & Parking
            // =========================================================
            CommonTabBar(
              controller: _tabController,
              onTap: _viewModel.setActiveTab,
              items: [
                CommonTabItem(
                  label: strings.wards,
                  icon: Icons.location_city_rounded,
                ),
                CommonTabItem(
                  label: strings.parking,
                  icon: Icons.local_parking_rounded,
                ),
              ],
            ),

            // =========================================================
            // 2. Tab Content (Search, Filters, Date Range & Report List)
            // =========================================================
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  AttendanceReportTabContent(
                    viewModel: _viewModel,
                    searchController: _searchController,
                  ),
                  AttendanceReportTabContent(
                    viewModel: _viewModel,
                    searchController: _searchController,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
