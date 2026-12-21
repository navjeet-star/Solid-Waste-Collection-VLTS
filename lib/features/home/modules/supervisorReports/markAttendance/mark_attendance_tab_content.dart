import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/features/home/items/employee_attendance_item.dart';
import 'package:vlts_swc/models/EmployeeAttendanceRecord.dart';
import 'package:vlts_swc/models/WardOption.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_search_bar.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';
import 'package:vlts_swc/widgets/dropdown/common_ward_list_dropdown.dart';

/// Reusable tab body for both Wards and Parking attendance tabs.
class MarkAttendanceTabContent extends StatelessWidget {
  final TextEditingController searchController;
  final RxString searchQuery;
  final String searchHint;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onSearchClear;
  final RxString selectedFilterId;
  final RxList<WardOption> filterOptions;
  final String dropdownHint;
  final String allOptionLabel;
  final IconData dropdownIcon;
  final ValueChanged<String?> onFilterChanged;
  final RxBool isLoading;
  final bool Function() isError;
  final String Function() errorMessage;
  final List<EmployeeAttendanceRecord> Function() itemsBuilder;
  final void Function(String employeeId, String status) onStatusChanged;

  const MarkAttendanceTabContent({
    super.key,
    required this.searchController,
    required this.searchQuery,
    required this.searchHint,
    required this.onSearchChanged,
    required this.onSearchClear,
    required this.selectedFilterId,
    required this.filterOptions,
    required this.dropdownHint,
    required this.allOptionLabel,
    required this.dropdownIcon,
    required this.onFilterChanged,
    required this.isLoading,
    required this.isError,
    required this.errorMessage,
    required this.itemsBuilder,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return NestedScrollView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CommonSearchBar(
                  controller: searchController,
                  hintText: searchHint,
                  backgroundColor:
                      colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                  borderColor: colorScheme.outline.withValues(alpha: 0.2),
                  onChanged: onSearchChanged,
                  onClear: onSearchClear,
                ),
                const SizedBox(height: 10),
                Obx(
                  () => CommonWardListDropdown(
                    value: selectedFilterId.value,
                    wards: filterOptions.toList(),
                    hintText: dropdownHint,
                    allOptionLabel: allOptionLabel,
                    prefixIcon: dropdownIcon,
                    onChanged: onFilterChanged,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
      body: Obx(() {
        if (isLoading.value) {
          return const CommonShimmer(
            itemCount: 8,
            spacing: 14,
          );
        }

        final list = itemsBuilder();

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
            return EmployeeAttendanceItem(
              employee: employee,
              onStatusChanged: (status) =>
                  onStatusChanged(employee.id, status),
            );
          },
        );
      }),
    );
  }
}
