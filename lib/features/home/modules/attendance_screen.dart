import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';
import 'package:vlts_swc/features/home/items/attendance_card_item.dart';
import 'package:vlts_swc/features/home/viewModels/home_view_model.dart';
import 'package:vlts_swc/models/AttendanceStatusModel.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_date_picker.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_grouped_dropdown.dart';
import 'package:vlts_swc/widgets/common_search_bar.dart';


class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  late final HomeViewModel _homeViewModel;
  final TextEditingController _searchController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  String? _selectedOption = 'all';
  String _selectedUlbId = '';
  String _searchQuery = '';


  @override
  void initState() {
    super.initState();
    _homeViewModel = Get.isRegistered<HomeViewModel>()
        ? Get.find<HomeViewModel>()
        : Get.put(HomeViewModel());

      _homeViewModel.fetchAttendanceStatus(
        date: _selectedDate,
        ulbId: _selectedUlbId,
      );
  }

  void _onDateChanged(DateTime newDate) {
    setState(() {
      _selectedDate = newDate;
    });
    _homeViewModel.fetchAttendanceStatus(
      date: newDate,
      ulbId: _selectedUlbId,
    );
  }

  void _onUlbChanged(String? ulbId) {
    setState(() {
      _selectedOption = ulbId;
      _selectedUlbId = (ulbId == null || ulbId == 'all') ? '' : ulbId;
    });

    _homeViewModel.fetchAttendanceStatus(
      date: _selectedDate,
      ulbId: _selectedUlbId,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Filters the attendance list according to selected category and search text
  List<AttendanceStatusList> _filterRecords(List<AttendanceStatusList> records) {
    return records.where((item) {
      // 1. Search Query filter
      if (_searchQuery.isNotEmpty) {
        final matchesQuery = item.get_ulb_name.toLowerCase().contains(_searchQuery.toLowerCase());
        if (!matchesQuery) return false;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: strings.attendanceDashboard,
        centerTitle: false,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // =========================================================
            // 1. Filters Header (Dropdown + Date Picker + Search)
            // =========================================================
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                border: Border(
                  bottom: BorderSide(
                    color: colorScheme.outline.withValues(alpha: 0.12),
                  ),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      // A. Grouped ULB Selector Dropdown
                      Expanded(
                        flex: 5,
                        child: CommonGroupedDropdown<String>(
                          value: _selectedOption,
                          hintText: strings.selectUlb,
                          onChanged: _onUlbChanged,
                        ),
                      ),

                      const SizedBox(width: 8),

                      // B. Date Picker Filter
                      Expanded(
                        flex: 4,
                        child: CommonDatePicker(
                          selectedDate: _selectedDate,
                          lastDate: DateTime.now(),
                          height: 44,
                          borderRadius: BorderRadius.circular(10),
                          backgroundColor: colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.35),
                          borderColor:
                              colorScheme.outline.withValues(alpha: 0.20),
                          onDateSelected: _onDateChanged,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // C. Compact Common Search Bar
                  CommonSearchBar(
                    controller: _searchController,
                    hintText: strings.searchUlb,
                    onChanged: (val) {
                      setState(() {
                        _searchQuery = val.trim();
                      });
                    },
                    onClear: () {
                      setState(() {
                        _searchQuery = '';
                      });
                    },
                  ),
                ],
              ),
            ),

            // =========================================================
            // 2. Reactive Attendance Listing & State Management
            // =========================================================
            Expanded(
              child: Obx(() {
                if (_homeViewModel.isLoading.value) {
                  return const CommonShimmer(
                    itemCount: 12,
                    spacing: 14,
                  );
                }

                final apiList = _homeViewModel.attendanceStatusList;
                final List<AttendanceStatusList> allRecords = (_homeViewModel.isError) ? AttendanceStatusList.sampleList : apiList.toList();

                final filteredList = _filterRecords(allRecords);


                return ListView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding: const EdgeInsets.only(top: 10, bottom: 24),
                  children: [
                    // B. Active Results Count Bar
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${filteredList.length} ${strings.allUlbs}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          if (_selectedOption != 'all' ||
                              _searchQuery.isNotEmpty ||
                              _selectedDate.year != DateTime.now().year ||
                              _selectedDate.month != DateTime.now().month ||
                              _selectedDate.day != DateTime.now().day)
                            InkWell(
                              onTap: () {
                                final currentDate = DateTime.now();
                                setState(() {
                                  _selectedOption = 'all';
                                  _selectedUlbId = '';
                                  _selectedDate = currentDate;
                                  _searchController.clear();
                                  _searchQuery = '';
                                });
                                _homeViewModel.fetchAttendanceStatus(
                                  date: currentDate,
                                  ulbId: '',
                                );
                              },
                              child: Text(
                                strings.resetFilters,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.primary,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    // C. Empty View or List of Attendance Cards
                    if (filteredList.isEmpty)
                      const Padding(
                        padding: EdgeInsets.only(top: 40),
                        child: CommonEmptyView(),
                      )
                    else
                      ...filteredList.map(
                        (item) => AttendanceCardItem(
                          record: item,
                          onTap: () {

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
    );
  }
}
