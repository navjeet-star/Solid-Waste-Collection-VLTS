import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/common_utils/common_dialog.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/markAttendance/mark_attendance_tab_content.dart';
import 'package:vlts_swc/features/home/viewModels/attendance_view_model.dart';
import 'package:vlts_swc/models/EmployeDetails.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_tab_bar.dart';

class MarkAttendanceScreen extends StatefulWidget {
  const MarkAttendanceScreen({super.key});

  @override
  State<MarkAttendanceScreen> createState() => _MarkAttendanceScreenState();
}

class _MarkAttendanceScreenState extends State<MarkAttendanceScreen> with SingleTickerProviderStateMixin {
  late final AttendanceViewModel _viewModel;
  late final TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    _viewModel = Get.isRegistered<AttendanceViewModel>()
        ? Get.find<AttendanceViewModel>()
        : Get.put(AttendanceViewModel());

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _setActiveTab(_tabController.index);
      }
    });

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
      _viewModel.fetchAttendanceEmployeeList(
        wardId: _viewModel.selectedWardId.value,
      );
    } else {
      _viewModel.selectedParkingId.value = id ?? '';
      _viewModel.fetchAttendanceEmployeeList(
        parkingId: _viewModel.selectedParkingId.value,
      );
    }
  }


  //when search is done
  void updateActiveSearchQuery(String query) {
    _viewModel.searchQuery.value = query;
  }

  List<EmployeDetails> get currentFilteredEmployees {
    final source = _viewModel.activeTabIndex.value == 0
        ? _viewModel.wardEmployees
        : _viewModel.parkingEmployees;
    final query = _viewModel.searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return source.toList();
    return source
        .where(
          (employee) =>
              (employee.employeeName ?? '').toLowerCase().contains(query) ||
              (employee.mobileNumber ?? '').toLowerCase().contains(query),
        ).toList();
  }

  @override
  void dispose() {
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
                        child: Obx(
                          () => Text(
                            '${strings.todayDateTime}: ${DateTimeUtils.formatDateTimeWithSeconds(_viewModel.currentTime.value)}',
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
                        child: Obx(() {
                          final window = _viewModel.attendanceWindow.value;
                          return Text(
                            window.isEmpty ? strings.attendanceMarkingWindow : window,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.primary,
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: Obx(
                () {
                  final state = _viewModel.windowState.value;
                  if (state != AttendanceWindowStatus.withinWindow) {
                    final isBefore =
                        state == AttendanceWindowStatus.beforeStart;
                    final statusColor =
                        isBefore ? colorScheme.yellow : colorScheme.red;
                    final message = isBefore
                        ? strings.attendanceNotYetAvailable
                        : strings.attendanceTimeReached;

                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 24,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: statusColor.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isBefore
                                    ? Icons.hourglass_top_rounded
                                    : Icons.timer_off_rounded,
                                size: 42,
                                color: statusColor,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                message,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: statusColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }

                  final hasParking = _viewModel.hasParking;
                  if (!hasParking) {
                    return MarkAttendanceTabContent(
                      viewModel: _viewModel,
                      searchController: _searchController,
                      onFilterChanged: selectWardOrParking,
                      onSearchChanged: updateActiveSearchQuery,
                      filteredEmployeesBuilder: () => currentFilteredEmployees,
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // =========================================================
                      // Top Tabs: Wards & Parking
                      // =========================================================
                      CommonTabBar(
                        controller: _tabController,
                        margin: const EdgeInsets.fromLTRB(16, 6, 16, 4),
                        onTap: _setActiveTab,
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
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            // Tab 1: Wards
                            MarkAttendanceTabContent(
                              viewModel: _viewModel,
                              searchController: _searchController,
                              onFilterChanged: selectWardOrParking,
                              onSearchChanged: updateActiveSearchQuery,
                              filteredEmployeesBuilder: () => currentFilteredEmployees,
                            ),

                            // Tab 2: Parking
                            MarkAttendanceTabContent(
                              viewModel: _viewModel,
                              searchController: _searchController,
                              onFilterChanged: selectWardOrParking,
                              onSearchChanged: updateActiveSearchQuery,
                              filteredEmployeesBuilder: () => currentFilteredEmployees,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () {
          if (_viewModel.windowState.value !=
                  AttendanceWindowStatus.withinWindow ||
              _viewModel.isCurrentListFinal) {
            return const SizedBox.shrink();
          }
          return SafeArea(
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
              child: CommonButton(
                text: strings.submit,
                icon: Icons.check_rounded,
                height: 48,
                onPressed: _viewModel.isLoading.value ||
                        _viewModel.isSubmitting.value
                    ? null
                    : () => CommonDialog.showAttendanceSubmitDialog(
                          context,
                          onSaveDraft: () => _viewModel.saveAttendance(
                            isDraft: true,
                          ),
                          onFinalSubmit: () => _viewModel.saveAttendance(
                            isDraft: false,
                          ),
                        ),
              ),
            ),
          );
        },
      ),
    );
  }
}
