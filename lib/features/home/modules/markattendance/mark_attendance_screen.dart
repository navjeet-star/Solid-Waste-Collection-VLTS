import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/common_utils/decoration/common_decorations.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/items/employee_attendance_item.dart';
import 'package:vlts_swc/models/MarkAttendanceModel.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_search_bar.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';
import 'package:vlts_swc/widgets/dropdown/common_ward_list_dropdown.dart';

export 'package:vlts_swc/models/MarkAttendanceModel.dart';

/// MVVM ViewModel managing ward selection, search query, and employee
/// attendance statuses for [MarkAttendanceScreen].
class MarkAttendanceViewModel extends BaseViewModel {
  final RxList<WardOption> wards = <WardOption>[
    const WardOption(id: '', name: ''),
    const WardOption(id: '1', name: 'Ward 01 - Mallital'),
    const WardOption(id: '2', name: 'Ward 02 - Tallital'),
    const WardOption(id: '3', name: 'Ward 03 - Rajpur'),
    const WardOption(id: '4', name: 'Ward 04 - Jakhan'),
  ].obs;

  final RxList<EmployeeAttendanceRecord> employees = <EmployeeAttendanceRecord>[
    const EmployeeAttendanceRecord(
      id: 'E01',
      name: 'Rajesh Kumar',
      phone: '9876543210',
      wardId: '1',
      wardName: 'Ward 01 - Mallital',
    ),
    const EmployeeAttendanceRecord(
      id: 'E02',
      name: 'Sunita Devi',
      phone: '9876543211',
      wardId: '1',
      wardName: 'Ward 01 - Mallital',
    ),
    const EmployeeAttendanceRecord(
      id: 'E03',
      name: 'Amit Verma',
      phone: '9876543212',
      wardId: '2',
      wardName: 'Ward 02 - Tallital',
    ),
    const EmployeeAttendanceRecord(
      id: 'E04',
      name: 'Priya Rawat',
      phone: '9876543213',
      wardId: '2',
      wardName: 'Ward 02 - Tallital',
    ),
    const EmployeeAttendanceRecord(
      id: 'E05',
      name: 'Manoj Bisht',
      phone: '9876543214',
      wardId: '3',
      wardName: 'Ward 03 - Rajpur',
    ),
    const EmployeeAttendanceRecord(
      id: 'E06',
      name: 'Kavita Negi',
      phone: '9876543215',
      wardId: '4',
      wardName: 'Ward 04 - Jakhan',
    ),
  ].obs;

  final RxString selectedWardId = ''.obs;
  final RxString searchQuery = ''.obs;

  List<EmployeeAttendanceRecord> get filteredEmployees {
    final ward = selectedWardId.value;
    final query = searchQuery.value.trim().toLowerCase();

    return employees.where((employee) {
      final matchesWard = ward.isEmpty || employee.wardId == ward;
      if (!matchesWard) return false;

      if (query.isEmpty) return true;
      return employee.name.toLowerCase().contains(query) ||
          employee.phone.toLowerCase().contains(query);
    }).toList();
  }

  int countByStatus(AttendanceMarkStatus status) =>
      filteredEmployees.where((e) => e.status == status).length;

  void selectWard(String? wardId) {
    selectedWardId.value = wardId ?? '';
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  void updateEmployeeStatus(
    String employeeId,
    AttendanceMarkStatus newStatus,
  ) {
    final index = employees.indexWhere((e) => e.id == employeeId);
    if (index == -1) return;
    employees[index] = employees[index].copyWith(status: newStatus);
  }

  void resetFilters() {
    selectedWardId.value = '';
    searchQuery.value = '';
  }

  Future<void> submitAttendance(String successMessage) async {
    try {
      setLoading();
      await Future<void>.delayed(const Duration(milliseconds: 250));
      setSuccess();
      CommonFunctions.showToast(successMessage, isError: false);
    } catch (e) {
      setError(e.toString());
    } finally {
      if (isLoading.value && !isError && !isSuccess) {
        resetState();
      }
    }
  }
}

class MarkAttendanceScreen extends StatefulWidget {
  const MarkAttendanceScreen({super.key});

  @override
  State<MarkAttendanceScreen> createState() => _MarkAttendanceScreenState();
}

class _MarkAttendanceScreenState extends State<MarkAttendanceScreen> {
  late final MarkAttendanceViewModel _viewModel;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _viewModel = Get.isRegistered<MarkAttendanceViewModel>()
        ? Get.find<MarkAttendanceViewModel>()
        : Get.put(MarkAttendanceViewModel());
  }

  @override
  void dispose() {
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
          children: [
            // =========================================================
            // 1. Top Control Card: Ward Dropdown, Search Bar & Submit
            // =========================================================
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CommonSearchBar(
                    controller: _searchController,
                    hintText: strings.searchEmployeeHint,
                    backgroundColor: colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.35),
                    borderColor: colorScheme.outline.withValues(alpha: 0.2),
                    onChanged: _viewModel.updateSearchQuery,
                    onClear: () => _viewModel.updateSearchQuery(''),
                  ),
                  const SizedBox(height: 10),
                  Obx(
                    () => CommonWardListDropdown(
                      value: _viewModel.selectedWardId.value,
                      wards: _viewModel.wards.toList(),
                      hintText: strings.selectWard,
                      onChanged: _viewModel.selectWard,
                    ),
                  ),
                ],
              ),
            ),

            // =========================================================
            // 2. Live Status Summary & Scrollable Employee List
            // =========================================================
            Expanded(
              child: Obx(() {
                if (_viewModel.isLoading.value) {
                  return const CommonShimmer(
                    itemCount: 8,
                    spacing: 14,
                  );
                }

                final list = _viewModel.filteredEmployees;

                if (_viewModel.isError && list.isEmpty) {
                  return CommonEmptyView(
                    subtitle: _viewModel.errorMessage,
                    action: TextButton.icon(
                      onPressed: () {
                        _searchController.clear();
                        _viewModel.resetFilters();
                      },
                      icon: const Icon(Icons.refresh_rounded),
                      label: Text(strings.resetFilters),
                    ),
                  );
                }

                if (list.isEmpty) {
                  return CommonEmptyView(
                    subtitle: strings.tryAdjustingFilters,
                    action: TextButton.icon(
                      onPressed: () {
                        _searchController.clear();
                        _viewModel.resetFilters();
                      },
                      icon: const Icon(Icons.filter_alt_off_rounded),
                      label: Text(strings.resetFilters),
                    ),
                  );
                }

                return Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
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
                                _viewModel.updateEmployeeStatus(
                              employee.id,
                              status,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              }),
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
                  : () => _viewModel.submitAttendance(
                        strings.attendanceSubmitted,
                      ),
            ),
          ),
        ),
      ),
    );
  }
}

