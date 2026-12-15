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
      UlbMasterModel(isHeader: false, uLBId: 'all', uLBName: strings.allUlb, uLBType: ''),
      UlbMasterModel(isHeader: true, uLBType: strings.nagarNigam, uLBTypeID: '4'),
      UlbMasterModel(isHeader: false, uLBId: 'nn_1', uLBName: '1', uLBType: strings.nagarNigam, uLBTypeID: '4'),
      UlbMasterModel(isHeader: false, uLBId: 'nn_2', uLBName: '2', uLBType: strings.nagarNigam, uLBTypeID: '4'),
      UlbMasterModel(isHeader: false, uLBId: 'nn_3', uLBName: '3', uLBType: strings.nagarNigam, uLBTypeID: '4'),
      UlbMasterModel(isHeader: false, uLBId: 'nn_4', uLBName: '4', uLBType: strings.nagarNigam, uLBTypeID: '4'),
      UlbMasterModel(isHeader: true, uLBType: strings.nagarPalikaParishad, uLBTypeID: '5'),
      UlbMasterModel(isHeader: false, uLBId: 'npp_1', uLBName: '1', uLBType: strings.nagarPalikaParishad, uLBTypeID: '5'),
      UlbMasterModel(isHeader: false, uLBId: 'npp_2', uLBName: '2', uLBType: strings.nagarPalikaParishad, uLBTypeID: '5'),
      UlbMasterModel(isHeader: false, uLBId: 'npp_3', uLBName: '3', uLBType: strings.nagarPalikaParishad, uLBTypeID: '5'),
      UlbMasterModel(isHeader: false, uLBId: 'npp_4', uLBName: '4', uLBType: strings.nagarPalikaParishad, uLBTypeID: '5'),
      UlbMasterModel(isHeader: true, uLBType: strings.nagarPanchayat, uLBTypeID: '7'),
      UlbMasterModel(isHeader: false, uLBId: 'np_1', uLBName: '1', uLBType: strings.nagarPanchayat, uLBTypeID: '7'),
      UlbMasterModel(isHeader: false, uLBId: 'np_2', uLBName: '2', uLBType: strings.nagarPanchayat, uLBTypeID: '7'),
      UlbMasterModel(isHeader: false, uLBId: 'np_3', uLBName: '3', uLBType: strings.nagarPanchayat, uLBTypeID: '7'),
      UlbMasterModel(isHeader: false, uLBId: 'np_4', uLBName: '4', uLBType: strings.nagarPanchayat, uLBTypeID: '7'),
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
