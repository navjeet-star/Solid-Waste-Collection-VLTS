import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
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

  final RxList<WardOption> wards = WardOption.defaultWards.toList().obs;
  final RxList<WardOption> parkings = WardOption.defaultParkings.toList().obs;

  final RxList<EmployeeAttendanceRecord> _wardRecords =
      <EmployeeAttendanceRecord>[
    const EmployeeAttendanceRecord(
      id: 'E01',
      name: 'Rajesh Kumar',
      phone: '9876543210',
      wardId: '1',
      wardName: 'Ward 01 - Mallital',
      status: EmployeeAttendanceRecord.statusPresent,
      coName: 'Mahesh Kumar',
      supervisorName: 'Suresh Bisht',
      attendanceTime: '06:42 AM',
    ),
    const EmployeeAttendanceRecord(
      id: 'E02',
      name: 'Sunita Devi',
      phone: '9876543211',
      wardId: '1',
      wardName: 'Ward 01 - Mallital',
      status: EmployeeAttendanceRecord.statusPresent,
      coName: 'Ramesh Lal',
      supervisorName: 'Suresh Bisht',
      attendanceTime: '06:55 AM',
    ),
    const EmployeeAttendanceRecord(
      id: 'E03',
      name: 'Amit Verma',
      phone: '9876543212',
      wardId: '2',
      wardName: 'Ward 02 - Tallital',
      status: EmployeeAttendanceRecord.statusAbsent,
      coName: 'Vijay Verma',
      supervisorName: 'Rakesh Joshi',
      attendanceTime: '--',
    ),
    const EmployeeAttendanceRecord(
      id: 'E04',
      name: 'Priya Rawat',
      phone: '9876543213',
      wardId: '2',
      wardName: 'Ward 02 - Tallital',
      status: EmployeeAttendanceRecord.statusLeave,
      coName: 'Harish Rawat',
      supervisorName: 'Rakesh Joshi',
      attendanceTime: '--',
    ),
    const EmployeeAttendanceRecord(
      id: 'E05',
      name: 'Manoj Bisht',
      phone: '9876543214',
      wardId: '3',
      wardName: 'Ward 03 - Rajpur',
      status: EmployeeAttendanceRecord.statusPresent,
      coName: 'Dinesh Bisht',
      supervisorName: 'Anil Pant',
      attendanceTime: '07:10 AM',
    ),
    const EmployeeAttendanceRecord(
      id: 'E06',
      name: 'Kavita Negi',
      phone: '9876543215',
      wardId: '4',
      wardName: 'Ward 04 - Jakhan',
      status: EmployeeAttendanceRecord.statusNotMarked,
      coName: 'Mohan Negi',
      supervisorName: 'Anil Pant',
      attendanceTime: '--',
    ),
  ].obs;

  final RxList<EmployeeAttendanceRecord> _parkingRecords =
      <EmployeeAttendanceRecord>[
    const EmployeeAttendanceRecord(
      id: 'P01',
      name: 'Ramesh Chandra',
      phone: '9876501234',
      wardId: 'P1',
      wardName: 'Parking 01 - Haldwani',
      status: EmployeeAttendanceRecord.statusPresent,
      coName: 'Kishan Chandra',
      supervisorName: 'Naveen Bora',
      attendanceTime: '06:30 AM',
    ),
    const EmployeeAttendanceRecord(
      id: 'P02',
      name: 'Deepak Joshi',
      phone: '9876501235',
      wardId: 'P1',
      wardName: 'Parking 01 - Haldwani',
      status: EmployeeAttendanceRecord.statusAbsent,
      coName: 'Govind Joshi',
      supervisorName: 'Naveen Bora',
      attendanceTime: '--',
    ),
    const EmployeeAttendanceRecord(
      id: 'P03',
      name: 'Meena Pant',
      phone: '9876501236',
      wardId: 'P2',
      wardName: 'Parking 02 - Kathgodam',
      status: EmployeeAttendanceRecord.statusPresent,
      coName: 'Bhuwan Pant',
      supervisorName: 'Kamal Arya',
      attendanceTime: '07:05 AM',
    ),
    const EmployeeAttendanceRecord(
      id: 'P04',
      name: 'Suresh Arya',
      phone: '9876501237',
      wardId: 'P3',
      wardName: 'Parking 03 - Nainital',
      status: EmployeeAttendanceRecord.statusLeave,
      coName: 'Prem Arya',
      supervisorName: 'Kamal Arya',
      attendanceTime: '--',
    ),
    const EmployeeAttendanceRecord(
      id: 'P05',
      name: 'Geeta Tiwari',
      phone: '9876501238',
      wardId: 'P4',
      wardName: 'Parking 04 - Almora',
      status: EmployeeAttendanceRecord.statusNotMarked,
      coName: 'Hema Tiwari',
      supervisorName: 'Kamal Arya',
      attendanceTime: '--',
    ),
  ].obs;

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
    _applyLocalData();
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
          record.phone.toLowerCase().contains(query) ||
          record.id.toLowerCase().contains(query);
    }).toList();
  }

  int get totalCount => filteredRecords.length;

  int _countByStatus(String status) =>
      filteredRecords.where((record) => record.status == status).length;

  int get presentCount =>
      _countByStatus(EmployeeAttendanceRecord.statusPresent);

  int get absentCount =>
      _countByStatus(EmployeeAttendanceRecord.statusAbsent);

  int get leaveCount =>
      _countByStatus(EmployeeAttendanceRecord.statusLeave);

  int get notMarkedCount =>
      _countByStatus(EmployeeAttendanceRecord.statusNotMarked);

  void _applyLocalData() {
    final source =
        activeTabIndex.value == 0 ? _wardRecords : _parkingRecords;
    final dateText = DateTimeUtils.formatDisplayDate(startDate.value);
    reportRecords.assignAll(
      source.map(
        (record) => EmployeeAttendanceRecord(
          id: record.id,
          name: record.name,
          phone: record.phone,
          wardId: record.wardId,
          wardName: record.wardName,
          status: record.status,
          coName: record.coName,
          supervisorName: record.supervisorName,
          attendanceDate: dateText,
          attendanceTime: record.attendanceTime,
        ),
      ),
    );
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
