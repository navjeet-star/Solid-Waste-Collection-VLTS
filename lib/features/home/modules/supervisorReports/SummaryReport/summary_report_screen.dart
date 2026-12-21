import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/SummaryReport/summary_report_tab_content.dart';
import 'package:vlts_swc/models/SummaryReportModel.dart';
import 'package:vlts_swc/models/WardOption.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_tab_bar.dart';

/// MVVM ViewModel for [SummaryReportScreen].
class SummaryReportViewModel extends BaseViewModel {
  final RxInt activeTabIndex = 0.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedWardId = ''.obs;
  final RxString selectedParkingId = ''.obs;
  final Rx<DateTime> startDate = DateTime.now().obs;
  final Rx<DateTime> endDate = DateTime.now().obs;

  final RxList<WardOption> wards = WardOption.defaultWards.toList().obs;
  final RxList<WardOption> parkings = WardOption.defaultParkings.toList().obs;

  final RxList<SummaryReportModel> _wardRecords =
      SummaryReportModel.defaultWardSummaryRecords.toList().obs;
  final RxList<SummaryReportModel> _parkingRecords =
      SummaryReportModel.defaultParkingSummaryRecords.toList().obs;

  final RxList<SummaryReportModel> reportRecords =
      <SummaryReportModel>[].obs;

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

  List<SummaryReportModel> get filteredRecords {
    final query = searchQuery.value.trim().toLowerCase();
    final selectedId = currentSelectedFilterId;
    return reportRecords.where((record) {
      final matchesFilter =
          selectedId.isEmpty || record.wardId == selectedId;
      if (!matchesFilter) return false;
      if (query.isEmpty) return true;
      return (record.employeeName ?? '').toLowerCase().contains(query) ||
          (record.mobileNo ?? '').toLowerCase().contains(query) ||
          (record.employeeId ?? '').toLowerCase().contains(query);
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

class SummaryReportScreen extends StatefulWidget {
  const SummaryReportScreen({super.key});

  @override
  State<SummaryReportScreen> createState() => _SummaryReportScreenState();
}

class _SummaryReportScreenState extends State<SummaryReportScreen>
    with SingleTickerProviderStateMixin {
  late final SummaryReportViewModel _viewModel;
  late final TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _viewModel = Get.isRegistered<SummaryReportViewModel>()
        ? Get.find<SummaryReportViewModel>()
        : Get.put(SummaryReportViewModel());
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
                  SummaryReportTabContent(
                    viewModel: _viewModel,
                    searchController: _searchController,
                  ),
                  SummaryReportTabContent(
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
