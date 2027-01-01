import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/items/attendance_report_item.dart';
import 'package:vlts_swc/features/home/viewModels/attendance_view_model.dart';
import 'package:vlts_swc/models/EmployeDetails.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_date_picker.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_search_bar.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';
import 'package:vlts_swc/widgets/dropdown/common_ward_parking_list_dropdown.dart';

/// Tab body for [AttendanceReportScreen] managing search, ward/parking filter,
/// Start Date picker, Fetch button, and the attendance report list.
class AttendanceReportTabContent extends StatefulWidget {
  final AttendanceViewModel viewModel;

  const AttendanceReportTabContent({
    super.key,
    required this.viewModel,
  });

  @override
  State<AttendanceReportTabContent> createState() =>
      _AttendanceReportTabContentState();
}

class _AttendanceReportTabContentState extends State<AttendanceReportTabContent> {
  final TextEditingController _searchController = TextEditingController();
  DateTime _startDate = DateTime.now();
  Worker? _tabWorker;

  AttendanceViewModel get _viewModel => widget.viewModel;

  @override
  void initState() {
    super.initState();
    _tabWorker = ever<int>(_viewModel.activeTabIndex, (_) {
      _searchController.clear();
    });
  }

  @override
  void dispose() {
    _tabWorker?.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _fetchReport() {
    if (_viewModel.activeTabIndex.value == 0) {
      _viewModel.fetchAttendanceReport(
        fromDate: _startDate,
        toDate: _startDate,
        wardId: _viewModel.selectedWardId.value,
      );
    } else {
      _viewModel.fetchAttendanceReport(
        fromDate: _startDate,
        toDate: _startDate,
        parkingId: _viewModel.selectedParkingId.value,
      );
    }
  }

  void _selectWardOrParking(String? id) {
    if (_viewModel.activeTabIndex.value == 0) {
      _viewModel.selectedWardId.value = id ?? '';
    } else {
      _viewModel.selectedParkingId.value = id ?? '';
    }
  }

  void _updateSearchQuery(String query) {
    _viewModel.searchQuery.value = query;
  }

  List<EmployeDetails> get _filteredEmployees {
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
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return NestedScrollView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Compact Filter Card
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: colorScheme.cardBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: colorScheme.outline.withValues(alpha: 0.16),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme.shadow.withValues(alpha: 0.03),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CommonSearchBar(
                        controller: _searchController,
                        hintText: strings.searchEmployeeHint,
                        onChanged: _updateSearchQuery,
                        onClear: () => _updateSearchQuery(''),
                      ),
                      const SizedBox(height: 8),
                      Obx(() {
                        final isWards = _viewModel.activeTabIndex.value == 0;
                        final items = (isWards
                                ? _viewModel.wardList
                                : _viewModel.parkingList)
                            .toList();
                        return CommonWardParkingListDropdown(
                          value: isWards
                              ? _viewModel.selectedWardId.value
                              : _viewModel.selectedParkingId.value,
                          list: items,
                          hintText: isWards
                              ? strings.selectWard
                              : strings.selectParking,
                          allOptionLabel:
                              isWards ? strings.allWards : strings.allParkings,
                          prefixIcon: isWards
                              ? Icons.location_city_rounded
                              : Icons.local_parking_rounded,
                          onChanged: _selectWardOrParking,
                        );
                      }),
                      const SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            flex: 5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  strings.startDate,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                CommonDatePicker(
                                  selectedDate: _startDate,
                                  lastDate: DateTime.now(),
                                  dateFormatter:
                                      DateTimeUtils.formatDisplayDate,
                                  onDateSelected: (date) =>
                                      setState(() => _startDate = date),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 4,
                            child: Obx(
                              () => CommonButton(
                                text: strings.searchLabel,
                                height: 40,
                                font_size: 13,
                                onPressed: _viewModel.isLoading.value
                                    ? null
                                    : _fetchReport,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ],
      body: Obx(() {
        if (_viewModel.isLoading.value) {
          return const CommonShimmer(
            itemCount: 8,
            spacing: 14,
          );
        }

        final list = _filteredEmployees;

        if (list.isEmpty) {
          return const Padding(
            padding: EdgeInsets.only(top: 40),
            child: CommonEmptyView(),
          );
        }

        return ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          itemCount: list.length,
          itemBuilder: (context, index) {
            final employee = list[index];
            return AttendanceReportItem(
              key: ValueKey(employee.employeeId ?? index),
              record: employee,
              isWardTab: _viewModel.activeTabIndex.value == 0,
            );
          },
        );
      }),
    );
  }
}
