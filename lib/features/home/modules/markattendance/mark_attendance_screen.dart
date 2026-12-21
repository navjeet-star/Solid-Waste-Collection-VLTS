import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/common_utils/common_dialog.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/features/home/modules/markattendance/attendance_tab_content.dart';
import 'package:vlts_swc/models/EmployeeAttendanceRecord.dart';
import 'package:vlts_swc/models/WardOption.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_button.dart';

export 'package:vlts_swc/models/EmployeeAttendanceRecord.dart';
export 'package:vlts_swc/models/WardOption.dart';

/// MVVM ViewModel managing ward selection, search query, and employee
/// attendance statuses for [MarkAttendanceScreen].
class MarkAttendanceViewModel extends BaseViewModel {
  final RxList<WardOption> wards = WardOption.defaultWards.toList().obs;
  final RxList<EmployeeAttendanceRecord> employees =
      EmployeeAttendanceRecord.defaultWardEmployees.toList().obs;
  final RxList<WardOption> parkings = WardOption.defaultParkings.toList().obs;
  final RxList<EmployeeAttendanceRecord> parkingEmployees =
      EmployeeAttendanceRecord.defaultParkingEmployees.toList().obs;

  final RxString selectedWardId = ''.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedParkingId = ''.obs;
  final RxString parkingSearchQuery = ''.obs;
  final RxBool isDraftSaved = false.obs;

  List<EmployeeAttendanceRecord> _filterList(
    List<EmployeeAttendanceRecord> source,
    String selectedId,
    String rawQuery,
  ) {
    final query = rawQuery.trim().toLowerCase();
    return source.where((employee) {
      final matchesFilter = selectedId.isEmpty || employee.wardId == selectedId;
      if (!matchesFilter) return false;
      if (query.isEmpty) return true;
      return employee.name.toLowerCase().contains(query) ||
          employee.phone.toLowerCase().contains(query);
    }).toList();
  }

  List<EmployeeAttendanceRecord> get filteredEmployees =>
      _filterList(employees, selectedWardId.value, searchQuery.value);

  List<EmployeeAttendanceRecord> get filteredParkingEmployees => _filterList(
        parkingEmployees,
        selectedParkingId.value,
        parkingSearchQuery.value,
      );

  int countByStatus(String status) =>
      filteredEmployees.where((e) => e.status == status).length;

  void selectWard(String? wardId) {
    selectedWardId.value = wardId ?? '';
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  void _updateStatusInList(
    RxList<EmployeeAttendanceRecord> targetList,
    String employeeId,
    String newStatus,
  ) {
    final index = targetList.indexWhere((e) => e.id == employeeId);
    if (index == -1) return;
    targetList[index] = targetList[index].copyWith(status: newStatus);
  }

  void updateEmployeeStatus(String employeeId, String newStatus) =>
      _updateStatusInList(employees, employeeId, newStatus);

  void resetFilters() {
    selectedWardId.value = '';
    searchQuery.value = '';
  }

  void selectParking(String? parkingId) {
    selectedParkingId.value = parkingId ?? '';
  }

  void updateParkingSearchQuery(String query) {
    parkingSearchQuery.value = query;
  }

  void updateParkingEmployeeStatus(String employeeId, String newStatus) =>
      _updateStatusInList(parkingEmployees, employeeId, newStatus);

  void resetParkingFilters() {
    selectedParkingId.value = '';
    parkingSearchQuery.value = '';
  }
}

class MarkAttendanceScreen extends StatefulWidget {
  const MarkAttendanceScreen({super.key});

  @override
  State<MarkAttendanceScreen> createState() => _MarkAttendanceScreenState();
}

class _MarkAttendanceScreenState extends State<MarkAttendanceScreen>
    with SingleTickerProviderStateMixin {
  late final MarkAttendanceViewModel _viewModel;
  late final TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _parkingSearchController =
      TextEditingController();
  late final ValueNotifier<DateTime> _currentTime;
  Timer? _clockTimer;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _viewModel = Get.isRegistered<MarkAttendanceViewModel>()
        ? Get.find<MarkAttendanceViewModel>()
        : Get.put(MarkAttendanceViewModel());
    _currentTime = ValueNotifier<DateTime>(DateTime.now());
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _currentTime.value = DateTime.now();
    });
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _currentTime.dispose();
    _tabController.dispose();
    _searchController.dispose();
    _parkingSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: strings.markAttendance,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
                  // =========================================================
                  // Today Date & Time + Attendance Marking Window
                  // =========================================================
                  Container(
                    margin: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: colorScheme.primary.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today_rounded,
                              size: 15,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: ValueListenableBuilder<DateTime>(
                                valueListenable: _currentTime,
                                builder: (context, now, _) => Text(
                                  '${strings.todayDateTime}: ${DateTimeUtils.formatDateTimeWithSeconds(now)}',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              size: 15,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                strings.attendanceMarkingWindow,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // =========================================================
                  // Top Tabs: Wards & Parking
                  // =========================================================
                  Container(
                    margin: const EdgeInsets.fromLTRB(16, 6, 16, 4),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: colorScheme.outline.withValues(alpha: 0.16),
                      ),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      indicatorSize: TabBarIndicatorSize.tab,
                      dividerColor: Colors.transparent,
                      indicator: BoxDecoration(
                        color: colorScheme.primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      labelColor: Colors.white,
                      unselectedLabelColor: colorScheme.onSurfaceVariant,
                      labelStyle: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                      tabs: [
                        Tab(
                          height: 38,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.location_city_rounded, size: 17),
                              const SizedBox(width: 6),
                              Text(strings.wards),
                            ],
                          ),
                        ),
                        Tab(
                          height: 38,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.local_parking_rounded, size: 17),
                              const SizedBox(width: 6),
                              Text(strings.parking),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Tab 1: Wards
                  AttendanceTabContent(
                    searchController: _searchController,
                    searchQuery: _viewModel.searchQuery,
                    searchHint: strings.searchEmployeeHint,
                    onSearchChanged: _viewModel.updateSearchQuery,
                    onSearchClear: () => _viewModel.updateSearchQuery(''),
                    selectedFilterId: _viewModel.selectedWardId,
                    filterOptions: _viewModel.wards,
                    dropdownHint: strings.selectWard,
                    allOptionLabel: strings.allWards,
                    dropdownIcon: Icons.location_city_rounded,
                    onFilterChanged: _viewModel.selectWard,
                    isLoading: _viewModel.isLoading,
                    isError: () => _viewModel.isError,
                    errorMessage: () => _viewModel.errorMessage,
                    itemsBuilder: () => _viewModel.filteredEmployees,
                    onStatusChanged: _viewModel.updateEmployeeStatus,
                  ),

                  // Tab 2: Parking
                  AttendanceTabContent(
                    searchController: _parkingSearchController,
                    searchQuery: _viewModel.parkingSearchQuery,
                    searchHint: strings.searchEmployeeHint,
                    onSearchChanged: _viewModel.updateParkingSearchQuery,
                    onSearchClear: () =>
                        _viewModel.updateParkingSearchQuery(''),
                    selectedFilterId: _viewModel.selectedParkingId,
                    filterOptions: _viewModel.parkings,
                    dropdownHint: strings.selectParking,
                    allOptionLabel: strings.allParkings,
                    dropdownIcon: Icons.local_parking_rounded,
                    onFilterChanged: _viewModel.selectParking,
                    isLoading: _viewModel.isLoading,
                    isError: () => _viewModel.isError,
                    errorMessage: () => _viewModel.errorMessage,
                    itemsBuilder: () => _viewModel.filteredParkingEmployees,
                    onStatusChanged: _viewModel.updateParkingEmployeeStatus,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            border: Border(
              top: BorderSide(
                color: colorScheme.outline.withValues(alpha: 0.16),
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: colorScheme.shadow.withValues(alpha: 0.06),
                blurRadius: 10,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: Obx(
            () => CommonButton(
              text: strings.submit,
              icon: Icons.check_rounded,
              height: 48,
              onPressed: _viewModel.isLoading.value
                  ? null
                  : () => CommonDialog.showAttendanceSubmitDialog(
                        context,
                        onSaveDraft: () => showToast("save draft"),
                        onFinalSubmit: () => showToast("final submitted"),
                      ),
            ),
          ),
        ),
      ),
    );
  }
}

