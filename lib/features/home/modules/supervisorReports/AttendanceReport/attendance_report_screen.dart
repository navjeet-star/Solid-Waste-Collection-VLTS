import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_constants.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/AttendanceReport/attendance_report_tab_content.dart';
import 'package:vlts_swc/models/EmployeDetails.dart';
import 'package:vlts_swc/models/Items.dart';
import 'package:vlts_swc/models/MarkAttendanceModel.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_tab_bar.dart';

/// MVVM ViewModel for [AttendanceReportScreen].
class AttendanceReportViewModel extends BaseViewModel {
  final RxInt activeTabIndex = 0.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedWardId = ''.obs;
  final RxString selectedParkingId = ''.obs;
  final Rx<DateTime> startDate = DateTime.now().obs;

  final Rxn<MarkAttendanceModel> markAttendanceModel =
      Rxn<MarkAttendanceModel>();

  final RxList<Items> wards = Items.defaultWards.toList().obs;
  final RxList<Items> parkings = Items.defaultParkings.toList().obs;

  final RxList<EmployeDetails> _wardRecords = <EmployeDetails>[
    EmployeDetails(
      employeeId: 'E01',
      employeeName: 'Rajesh Kumar',
      fatherName: 'Mahesh Kumar',
      mobileNumber: '9876543210',
      wardId: '1',
      attendanceStatus: 'P',
    ),
    EmployeDetails(
      employeeId: 'E02',
      employeeName: 'Sunita Devi',
      fatherName: 'Harish Chandra',
      mobileNumber: '9876543211',
      wardId: '1',
      attendanceStatus: 'A',
    ),
    EmployeDetails(
      employeeId: 'E03',
      employeeName: 'Amit Verma',
      fatherName: 'Ramesh Verma',
      mobileNumber: '9876543212',
      wardId: '2',
      attendanceStatus: 'L',
    ),
    EmployeDetails(
      employeeId: 'E04',
      employeeName: 'Priya Rawat',
      fatherName: 'Mohan Rawat',
      mobileNumber: '9876543213',
      wardId: '2',
      attendanceStatus: '',
    ),
    EmployeDetails(
      employeeId: 'E05',
      employeeName: 'Manoj Bisht',
      fatherName: 'Govind Bisht',
      mobileNumber: '9876543214',
      wardId: '3',
      attendanceStatus: 'P',
    ),
  ].obs;

  final RxList<EmployeDetails> _parkingRecords = <EmployeDetails>[
    EmployeDetails(
      employeeId: 'P01',
      employeeName: 'Ramesh Chandra',
      fatherName: 'Kishan Lal',
      mobileNumber: '9876501234',
      wardId: 'P1',
      parkingId: 'P1',
      attendanceStatus: 'P',
    ),
    EmployeDetails(
      employeeId: 'P02',
      employeeName: 'Deepak Joshi',
      fatherName: 'Navin Joshi',
      mobileNumber: '9876501235',
      wardId: 'P2',
      parkingId: 'P2',
      attendanceStatus: 'A',
    ),
    EmployeDetails(
      employeeId: 'P03',
      employeeName: 'Meena Pant',
      fatherName: 'Dinesh Pant',
      mobileNumber: '9876501236',
      wardId: 'P3',
      parkingId: 'P3',
      attendanceStatus: 'L',
    ),
    EmployeDetails(
      employeeId: 'P04',
      employeeName: 'Suresh Arya',
      fatherName: 'Prem Arya',
      mobileNumber: '9876501237',
      wardId: 'P4',
      parkingId: 'P4',
      attendanceStatus: '',
    ),
  ].obs;

  final RxList<EmployeDetails> reportRecords = <EmployeDetails>[].obs;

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
    _applyLocalData();
  }

  String get currentSelectedFilterId =>
      activeTabIndex.value == 0 ? selectedWardId.value : selectedParkingId.value;

  List<Items> get currentDropdownOptions =>
      activeTabIndex.value == 0 ? wards : parkings;

  List<EmployeDetails> get filteredRecords {
    final query = searchQuery.value.trim().toLowerCase();
    final selectedId = currentSelectedFilterId;
    return reportRecords.where((record) {
      final filterId = activeTabIndex.value == 0
          ? (record.wardId ?? '')
          : (record.parkingId?.isNotEmpty == true
              ? record.parkingId!
              : (record.wardId ?? ''));
      final matchesFilter = selectedId.isEmpty || filterId == selectedId;
      if (!matchesFilter) return false;
      if (query.isEmpty) return true;
      return (record.employeeName ?? '').toLowerCase().contains(query) ||
          (record.mobileNumber ?? '').toLowerCase().contains(query) ||
          (record.employeeId ?? '').toLowerCase().contains(query);
    }).toList();
  }

  String resolveWardOrParkingName(EmployeDetails record) {
    final targetId = activeTabIndex.value == 0
        ? (record.wardId ?? '')
        : (record.parkingId?.isNotEmpty == true
            ? record.parkingId!
            : (record.wardId ?? ''));
    for (final item in currentDropdownOptions) {
      if (item.id == targetId) return item.name ?? targetId;
    }
    return targetId;
  }

  int get totalCount => filteredRecords.length;

  int _countByStatus(String status) => filteredRecords
      .where(
        (record) =>
            (record.attendanceStatus ?? '').trim().toUpperCase() == status,
      )
      .length;

  int get presentCount => _countByStatus(CommonConstants.attendancePresent);

  int get absentCount => _countByStatus(CommonConstants.attendanceAbsent);

  int get leaveCount => _countByStatus(CommonConstants.attendanceLeave);

  int get notMarkedCount => filteredRecords
      .where((record) {
        final status = (record.attendanceStatus ?? '').trim().toUpperCase();
        return status.isEmpty ||
            status == CommonConstants.attendanceNotMarked;
      })
      .length;

  void _applyLocalData() {
    final source =
        activeTabIndex.value == 0 ? _wardRecords : _parkingRecords;
    markAttendanceModel.value = MarkAttendanceModel(
      code: 'S',
      status: 200,
      data: source.toList(),
    );
    reportRecords.assignAll(markAttendanceModel.value?.data ?? <EmployeDetails>[]);
  }

  Future<void> fetchResults() async {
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
