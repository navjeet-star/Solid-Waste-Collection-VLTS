import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/items/summary_report_item.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/AttendanceReport/attendance_report_screen.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_date_picker.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_search_bar.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';
import 'package:vlts_swc/widgets/dropdown/common_ward_list_dropdown.dart';

/// Reusable tab body for [AttendanceReportScreen] containing search,
/// ward/parking filter, date range pickers, Fetch Results button, and report list.
class AttendanceReportTabContent extends StatelessWidget {
  final AttendanceReportViewModel viewModel;
  final TextEditingController searchController;

  const AttendanceReportTabContent({
    super.key,
    required this.viewModel,
    required this.searchController,
  });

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
                  controller: searchController,
                  hintText: strings.searchEmployeeHint,
                  backgroundColor: colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.35),
                  borderColor: colorScheme.outline.withValues(alpha: 0.2),
                  onChanged: viewModel.updateSearchQuery,
                  onClear: () => viewModel.updateSearchQuery(''),
                ),
                const SizedBox(height: 10),
                Obx(() {
                  final isWards = viewModel.activeTabIndex.value == 0;
                  return CommonWardListDropdown(
                    value: viewModel.currentSelectedFilterId,
                    wards: viewModel.currentDropdownOptions,
                    hintText:
                        isWards ? strings.selectWard : strings.selectParking,
                    allOptionLabel:
                        isWards ? strings.allWards : strings.allParkings,
                    prefixIcon: isWards
                        ? Icons.location_city_rounded
                        : Icons.local_parking_rounded,
                    onChanged: viewModel.selectWardOrParking,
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
                          Obx(
                            () => CommonDatePicker(
                              selectedDate: viewModel.startDate.value,
                              lastDate: DateTime.now(),
                              height: 44,
                              dateFormatter: DateTimeUtils.formatDisplayDate,
                              onDateSelected: viewModel.updateStartDate,
                              backgroundColor: colorScheme
                                  .surfaceContainerHighest
                                  .withValues(alpha: 0.35),
                              borderColor:
                                  colorScheme.outline.withValues(alpha: 0.2),
                            ),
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
                          Obx(
                            () => CommonDatePicker(
                              selectedDate: viewModel.endDate.value,
                              lastDate: DateTime.now(),
                              height: 44,
                              dateFormatter: DateTimeUtils.formatDisplayDate,
                              onDateSelected: viewModel.updateEndDate,
                              backgroundColor: colorScheme
                                  .surfaceContainerHighest
                                  .withValues(alpha: 0.35),
                              borderColor:
                                  colorScheme.outline.withValues(alpha: 0.2),
                            ),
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
                    onPressed: viewModel.isLoading.value
                        ? null
                        : () => viewModel.fetchResults(
                              invalidDateMessage:
                                  strings.toDateValidationError,
                            ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
      body: Obx(() {
        if (viewModel.isLoading.value) {
          return const CommonShimmer(
            itemCount: 6,
            spacing: 12,
          );
        }

        final records = viewModel.filteredRecords;
        if (records.isEmpty) {
          return const CommonEmptyView();
        }

        return ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
          itemCount: records.length,
          itemBuilder: (context, index) =>
              SummaryReportItem(record: records[index]),
        );
      }),
    );
  }
}
