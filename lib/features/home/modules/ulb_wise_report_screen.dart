import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/home/items/ulb_details_item.dart';
import 'package:vlts_swc/features/home/viewModels/home_view_model.dart';
import 'package:vlts_swc/models/UlbDetailsModel.dart';
import 'package:vlts_swc/models/UlbMasterModel.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_grouped_dropdown.dart';

class UlbWiseReportScreen extends StatefulWidget {
  final VoidCallback? onMenuTap;
  const UlbWiseReportScreen({super.key,this.onMenuTap});

  @override
  State<UlbWiseReportScreen> createState() => _UlbWiseReportScreenState();
}

class _UlbWiseReportScreenState extends State<UlbWiseReportScreen> {
  late final HomeViewModel _homeViewModel;
  String? _selectedOption = 'all';
  List<UlbDetailsModel> _displayedList = [];

  @override
  void initState() {
    super.initState();
    _homeViewModel = Get.isRegistered<HomeViewModel>()
        ? Get.find<HomeViewModel>()
        : Get.put(HomeViewModel());
    _displayedList = _homeViewModel.ulbList;
  }

  /// Filters data dynamically when an option is selected from the dropdown
  void _onDropdownChanged(String? val) {
    setState(() {
      _selectedOption = val;
      final all = _homeViewModel.ulbList;
      if (val == null || val == 'all') {
        _displayedList = all;
      } else {
        _displayedList = all
            .where((item) => item.ulbTypeId?.toString() == val || item.ulbId?.toString() == val)
            .toList();
      }
    });
  }

  /// Builds the grouped dropdown options matching the prompt specifications:
  /// - All ULB
  /// - Nagar Nigam: 1, 2, 3, 4
  /// - Nagar Palika Parishad: 1, 2, 3, 4
  /// - Nagar Panchayat: 1, 2, 3, 4
  List<UlbMasterModel> _buildDropdownItems(BuildContext context) {
    final strings = context.l10n;

    return [
      UlbMasterModel(isHeader: false, ulbId: '', ulbName: strings.allUlb, ulbType: ''),
      UlbMasterModel(isHeader: true, ulbType: strings.nagarNigam, ulbTypeId: ''),
      // UlbMasterModel(isHeader: false, ulbId: 'nn_1', ulbName: '1', ulbType: strings.nagarNigam, ulbTypeId: '4'),
      // UlbMasterModel(isHeader: false, ulbId: 'nn_2', ulbName: '2', ulbType: strings.nagarNigam, ulbTypeId: '4'),
      // UlbMasterModel(isHeader: false, ulbId: 'nn_3', ulbName: '3', ulbType: strings.nagarNigam, ulbTypeId: '4'),
      // UlbMasterModel(isHeader: false, ulbId: 'nn_4', ulbName: '4', ulbType: strings.nagarNigam, ulbTypeId: '4'),
      // UlbMasterModel(isHeader: true, ulbType: strings.nagarPalikaParishad, ulbTypeId: '5'),
      // UlbMasterModel(isHeader: false, ulbId: 'npp_1', ulbName: '1', ulbType: strings.nagarPalikaParishad, ulbTypeId: '5'),
      // UlbMasterModel(isHeader: false, ulbId: 'npp_2', ulbName: '2', ulbType: strings.nagarPalikaParishad, ulbTypeId: '5'),
      // UlbMasterModel(isHeader: false, ulbId: 'npp_3', ulbName: '3', ulbType: strings.nagarPalikaParishad, ulbTypeId: '5'),
      // UlbMasterModel(isHeader: false, ulbId: 'npp_4', ulbName: '4', ulbType: strings.nagarPalikaParishad, ulbTypeId: '5'),
      // UlbMasterModel(isHeader: true, ulbType: strings.nagarPanchayat, ulbTypeId: '7'),
      // UlbMasterModel(isHeader: false, ulbId: 'np_1', ulbName: '1', ulbType: strings.nagarPanchayat, ulbTypeId: '7'),
      // UlbMasterModel(isHeader: false, ulbId: 'np_2', ulbName: '2', ulbType: strings.nagarPanchayat, ulbTypeId: '7'),
      // UlbMasterModel(isHeader: false, ulbId: 'np_3', ulbName: '3', ulbType: strings.nagarPanchayat, ulbTypeId: '7'),
      // UlbMasterModel(isHeader: false, ulbId: 'np_4', ulbName: '4', ulbType: strings.nagarPanchayat, ulbTypeId: '7'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final dropdownItems = _buildDropdownItems(context);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: strings.ulbWiseDetails,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // =========================================================
            // Top Section: Grouped Dropdown (Filters automatically on selection)
            // =========================================================
            Container(
              margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: CommonGroupedDropdown<String>(
                value: _selectedOption,
                hintText: strings.selectUlb,
                onChanged: _onDropdownChanged,
              ),
            ),

            // =========================================================
            // Results Counter Bar
            // =========================================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${_displayedList.length} ${strings.allUlbs}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (_selectedOption != null && _selectedOption != 'all')
                    InkWell(
                      onTap: () {
                        setState(() {
                          _selectedOption = 'all';
                          _displayedList = _homeViewModel.ulbList;
                        });
                      },
                      child: Text(
                        strings.resetFilters,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 4),

            // =========================================================
            // 3. Scrollable ULB Details Listing
            // =========================================================
            Expanded(
              child:_displayedList.isEmpty
                      ? const CommonEmptyView()
                      : ListView.builder(
                        padding: const EdgeInsets.only(top: 4, bottom: 20),
                        physics: const AlwaysScrollableScrollPhysics(
                          parent: BouncingScrollPhysics(),
                        ),
                        itemCount: _displayedList.length,
                        itemBuilder: (context, index) {
                          final item = _displayedList[index];
                          return UlbDetailsItem(
                            item: item,
                            onTap: () {
                              // Can show quick details or snackbar
                            },
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Backwards compatibility alias
typedef UlbWiseDetailsScreen = UlbWiseReportScreen;
