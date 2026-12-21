import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/items/attendance_report_item.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/AttendanceReport/attendance_report_screen.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_date_picker.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_search_bar.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';
import 'package:vlts_swc/widgets/dropdown/common_ward_list_dropdown.dart';

/// Reusable tab body for [AttendanceReportScreen] containing compact search,
/// ward/parking filter, Start Date picker, Fetch Results button, summary counts,
/// and the attendance report list.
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
                        controller: searchController,
                        hintText: strings.searchEmployeeHint,
                        height: 40,
                        backgroundColor: colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.35),
                        borderColor: colorScheme.outline.withValues(alpha: 0.2),
                        onChanged: viewModel.updateSearchQuery,
                        onClear: () => viewModel.updateSearchQuery(''),
                      ),
                      const SizedBox(height: 8),
                      Obx(() {
                        final isWards = viewModel.activeTabIndex.value == 0;
                        return CommonWardListDropdown(
                          value: viewModel.currentSelectedFilterId,
                          wards: viewModel.currentDropdownOptions,
                          hintText: isWards
                              ? strings.selectWard
                              : strings.selectParking,
                          allOptionLabel:
                              isWards ? strings.allWards : strings.allParkings,
                          prefixIcon: isWards
                              ? Icons.location_city_rounded
                              : Icons.local_parking_rounded,
                          onChanged: viewModel.selectWardOrParking,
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
                                Obx(
                                  () => CommonDatePicker(
                                    selectedDate: viewModel.startDate.value,
                                    lastDate: DateTime.now(),
                                    height: 40,
                                    dateFormatter:
                                        DateTimeUtils.formatDisplayDate,
                                    onDateSelected: viewModel.updateStartDate,
                                    backgroundColor: colorScheme
                                        .surfaceContainerHighest
                                        .withValues(alpha: 0.35),
                                    borderColor: colorScheme.outline
                                        .withValues(alpha: 0.2),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 4,
                            child: Obx(
                              () => CommonButton(
                                text: strings.fetchResults,
                                icon: Icons.search_rounded,
                                height: 40,
                                font_size: 13,
                                onPressed: viewModel.isLoading.value
                                    ? null
                                    : viewModel.fetchResults,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // Compact Horizontal Attendance Summary Counts
                Obx(
                  () => Row(
                    children: [
                      Expanded(
                        child: _SummaryStatChip(
                          label: strings.total,
                          count: viewModel.totalCount,
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _SummaryStatChip(
                          label: strings.present,
                          count: viewModel.presentCount,
                          color: colorScheme.green,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _SummaryStatChip(
                          label: strings.absent,
                          count: viewModel.absentCount,
                          color: colorScheme.red,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _SummaryStatChip(
                          label: strings.leave,
                          count: viewModel.leaveCount,
                          color: colorScheme.yellow,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _SummaryStatChip(
                          label: strings.notMarked,
                          count: viewModel.notMarkedCount,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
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
            spacing: 10,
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
          padding: const EdgeInsets.fromLTRB(14, 2, 14, 16),
          itemCount: records.length,
          itemBuilder: (context, index) =>
              AttendanceReportItem(record: records[index]),
        );
      }),
    );
  }
}

class _SummaryStatChip extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _SummaryStatChip({
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.cardBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: color.withValues(alpha: 0.28),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$count',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
