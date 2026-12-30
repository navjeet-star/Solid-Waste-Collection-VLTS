import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/items/summary_report_item.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/SummaryReport/summary_report_screen.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_date_picker.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_search_bar.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';
import 'package:vlts_swc/widgets/dropdown/common_ward_parking_list_dropdown.dart';

/// Reusable tab body for [AttendanceReportScreen] containing search,
/// ward/parking filter, date range pickers, Fetch Results button, and report list.
class SummaryReportTabContent extends StatelessWidget {
  final SummaryReportViewModel viewModel;
  final TextEditingController searchController;

  const SummaryReportTabContent({
    super.key,
    required this.viewModel,
    required this.searchController,
  });

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
        Container(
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
                  onChanged: viewModel.updateSearchQuery,
                  onClear: () => viewModel.updateSearchQuery(''),
                ),
                const SizedBox(height: 10),
                Obx(() {
                  final isWards = viewModel.activeTabIndex.value == 0;
                  return CommonWardParkingListDropdown(
                    value: viewModel.currentSelectedFilterId,
                    list: viewModel.currentDropdownOptions,
                    hintText: isWards ? strings.selectWard : strings.selectParking,
                    allOptionLabel: isWards ? strings.allWards : strings.allParkings,
                    prefixIcon: isWards ? Icons.location_city_rounded : Icons.local_parking_rounded,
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
                              dateFormatter: DateTimeUtils.formatDisplayDate,
                              onDateSelected: viewModel.updateStartDate,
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
                              dateFormatter: DateTimeUtils.formatDisplayDate,
                              onDateSelected: viewModel.updateEndDate,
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
          Obx(() {
            if (viewModel.isLoading.value) {
              return const CommonShimmer(
                itemCount: 6,
                spacing: 12,
                shrinkWrap: true,
              );
            }

            final records = viewModel.filteredRecords;
            if (records.isEmpty) {
              return const Padding(
                padding: EdgeInsets.only(top: 32),
                child: CommonEmptyView(),
              );
            }

            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
              itemCount: records.length,
              itemBuilder: (context, index) =>
                  SummaryReportItem(record: records[index]),
            );
          }),
        ],
      ),
    );
  }
}
