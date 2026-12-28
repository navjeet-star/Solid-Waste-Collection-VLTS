import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/home/items/employee_attendance_item.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/markAttendance/mark_attendance_screen.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_search_bar.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';
import 'package:vlts_swc/widgets/dropdown/common_ward_list_dropdown.dart';

/// Reusable tab body for both Wards and Parking attendance tabs.
class MarkAttendanceTabContent extends StatelessWidget {
  final MarkAttendanceViewModel viewModel;
  final TextEditingController searchController;

  const MarkAttendanceTabContent({
    super.key,
    required this.viewModel,
    required this.searchController,
  });

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;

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
                  hintText: strings.searchEmployeeHint,
                  onChanged: viewModel.updateActiveSearchQuery,
                  onClear: () => viewModel.updateActiveSearchQuery(''),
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
              ],
            ),
          ),
        ),
      ],
      body: Obx(() {
        if (viewModel.isLoading.value) {
          return const CommonShimmer(
            itemCount: 8,
            spacing: 14,
          );
        }

        final list = viewModel.currentFilteredEmployees;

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
                  viewModel.updateActiveEmployeeStatus(employee.id, status),
            );
          },
        );
      }),
    );
  }
}
