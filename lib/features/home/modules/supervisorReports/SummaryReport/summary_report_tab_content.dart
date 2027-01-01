import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/items/summary_report_item.dart';
import 'package:vlts_swc/features/home/viewModels/attendance_view_model.dart';
import 'package:vlts_swc/models/EmployeDetails.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_date_picker.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_search_bar.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';
import 'package:vlts_swc/widgets/dropdown/common_ward_parking_list_dropdown.dart';

/// Tab body for [SummaryReportScreen] managing search, ward/parking filter,
/// date range pickers, Fetch Results button, and the summary report list.
class SummaryReportTabContent extends StatefulWidget {
  final AttendanceViewModel viewModel;

  const SummaryReportTabContent({
    super.key,
    required this.viewModel,
  });

  @override
  State<SummaryReportTabContent> createState() =>
      _SummaryReportTabContentState();
}

class _SummaryReportTabContentState extends State<SummaryReportTabContent> {
  final TextEditingController _searchController = TextEditingController();
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now();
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
    final start = DateTime(_startDate.year, _startDate.month, _startDate.day);
    final end = DateTime(_endDate.year, _endDate.month, _endDate.day);
    if (end.isBefore(start)) {
      if (mounted) {
        showToast(context.l10n.toDateValidationError);
      }
      return;
    }

    if (_viewModel.activeTabIndex.value == 0) {
      _viewModel.fetchAttendanceSummaryReport(
        fromDate: _startDate,
        toDate: _endDate,
        wardId: _viewModel.selectedWardId.value,
      );
    } else {
      _viewModel.fetchAttendanceSummaryReport(
        fromDate: _startDate,
        toDate: _endDate,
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
    final source = _viewModel.summaryReportList;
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
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colorScheme.cardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: colorScheme.outline.withValues(alpha: 0.18),
              ),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.shadow.withValues(alpha: 0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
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
                const SizedBox(height: 10),
                Obx(() {
                  final isWards = _viewModel.activeTabIndex.value == 0;
                  final items =
                      (isWards ? _viewModel.wardList : _viewModel.parkingList)
                          .toList();
                  return CommonWardParkingListDropdown(
                    value: isWards
                        ? _viewModel.selectedWardId.value
                        : _viewModel.selectedParkingId.value,
                    list: items,
                    hintText:
                        isWards ? strings.selectWard : strings.selectParking,
                    allOptionLabel:
                        isWards ? strings.allWards : strings.allParkings,
                    prefixIcon: isWards
                        ? Icons.location_city_rounded
                        : Icons.local_parking_rounded,
                    onChanged: _selectWardOrParking,
                  );
                }),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            strings.startDate,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          CommonDatePicker(
                            selectedDate: _startDate,
                            lastDate: DateTime.now(),
                            dateFormatter: DateTimeUtils.formatDisplayDate,
                            onDateSelected: (date) =>
                                setState(() => _startDate = date),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            strings.endDate,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          CommonDatePicker(
                            selectedDate: _endDate,
                            lastDate: DateTime.now(),
                            dateFormatter: DateTimeUtils.formatDisplayDate,
                            onDateSelected: (date) =>
                                setState(() => _endDate = date),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Obx(
                  () => CommonButton(
                    text: strings.fetchResults,
                    icon: Icons.search_rounded,
                    height: 44,
                    onPressed: _viewModel.isLoading.value ? null : _fetchReport,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
      body: Obx(() {
        if (_viewModel.isLoading.value) {
          return const CommonShimmer(
            itemCount: 6,
            spacing: 12,
          );
        }

        final list = _filteredEmployees;
        if (list.isEmpty) {
          return const Padding(
            padding: EdgeInsets.only(top: 32),
            child: CommonEmptyView(),
          );
        }

        return ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
          itemCount: list.length,
          itemBuilder: (context, index) => SummaryReportItem(
            key: ValueKey(list[index].employeeId ?? index),
            record: list[index],
            srNo: index + 1,
            isWardTab: _viewModel.activeTabIndex.value == 0,
          ),
        );
      }),
    );
  }
}
