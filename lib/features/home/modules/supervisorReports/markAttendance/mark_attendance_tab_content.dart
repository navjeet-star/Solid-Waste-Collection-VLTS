import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/home/items/employee_attendance_item.dart';
import 'package:vlts_swc/features/home/viewModels/attendance_view_model.dart';
import 'package:vlts_swc/models/EmployeDetails.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_search_bar.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';
import 'package:vlts_swc/widgets/dropdown/common_ward_parking_list_dropdown.dart';

/// Reusable tab body for both Wards and Parking attendance tabs.
class MarkAttendanceTabContent extends StatelessWidget {
  final AttendanceViewModel viewModel;
  final TextEditingController searchController;
  final ValueChanged<String?> onFilterChanged;
  final ValueChanged<String> onSearchChanged;
  final List<EmployeDetails> Function() filteredEmployeesBuilder;

  const MarkAttendanceTabContent({
    super.key,
    required this.viewModel,
    required this.searchController,
    required this.onFilterChanged,
    required this.onSearchChanged,
    required this.filteredEmployeesBuilder,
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
                  onChanged: onSearchChanged,
                  onClear: () => onSearchChanged(''),
                ),
                const SizedBox(height: 10),
                Obx(() {
                  final isWards = viewModel.activeTabIndex.value == 0;
                  final items = (isWards ? viewModel.wardList : viewModel.parkingList).toList();
                  return CommonWardParkingListDropdown(
                    value: isWards ? viewModel.selectedWardId.value : viewModel.selectedParkingId.value,
                    list: items,
                    hintText: isWards ? strings.selectWard : strings.selectParking,
                    allOptionLabel: isWards ? strings.allWards : strings.allParkings,
                    prefixIcon: isWards ? Icons.location_city_rounded : Icons.local_parking_rounded,
                    onChanged: onFilterChanged,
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

        final list = filteredEmployeesBuilder();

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
              isWardTab: viewModel.activeTabIndex.value == 0,
              onStatusChanged: (status) => viewModel.updateActiveEmployeeStatus(
                employee.employeeId ?? '',
                status,
              ),
            );
          },
        );
      }),
    );
  }
}
