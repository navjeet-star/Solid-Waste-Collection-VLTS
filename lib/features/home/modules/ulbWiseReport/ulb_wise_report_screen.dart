import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_constants.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/home/items/ulb_details_item.dart';
import 'package:vlts_swc/features/home/viewModels/ulb_details_view_model.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/dropdown/common_ulb_list_dropdown.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';

class UlbWiseReportScreen extends StatefulWidget {
  final VoidCallback? onMenuTap;
  const UlbWiseReportScreen({super.key,this.onMenuTap});

  @override
  State<UlbWiseReportScreen> createState() => _UlbWiseReportScreenState();
}

class _UlbWiseReportScreenState extends State<UlbWiseReportScreen> {
  late final UlbDetailsViewModel _ulbDetailsViewModel;
  String _selectedUlbId = '';

  @override
  void initState() {
    super.initState();
    _ulbDetailsViewModel = Get.isRegistered<UlbDetailsViewModel>()
        ? Get.find<UlbDetailsViewModel>()
        : Get.put(UlbDetailsViewModel());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _ulbDetailsViewModel.fetchUlbWiseDetails(ulbId: _selectedUlbId);
    });

  }

  /// Fetches filtered data from the API when an option is selected from the dropdown
  void _onDropdownChanged(String? option) {
    setState(() {
      _selectedUlbId = (option == null || option == CommonConstants.all) ? '' : option;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _ulbDetailsViewModel.fetchUlbWiseDetails(ulbId: _selectedUlbId);
    });
  }


  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
              child: CommonUlbListDropdown<String>(
                value: _selectedUlbId,
                hintText: strings.selectUlb,
                onChanged: _onDropdownChanged,
              ),
            ),

            // =========================================================
            // Results Counter Bar & Scrollable ULB Details Listing
            // =========================================================
            Expanded(
              child: Obx(() {
                if (_ulbDetailsViewModel.isLoading.value) {
                  return const CommonShimmer(
                    itemCount: 8,
                    spacing: 14,
                  );
                }

                if (_ulbDetailsViewModel.isError && _ulbDetailsViewModel.ulbWiseReportList.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: CommonEmptyView(),
                  );
                }

                final ulbList = _ulbDetailsViewModel.ulbWiseReportList;

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 4,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${ulbList.length} ${strings.allUlbs}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          if (_selectedUlbId.isNotEmpty)
                            InkWell(
                              onTap: () {
                                setState(() {
                                  _selectedUlbId = '';
                                });
                                _ulbDetailsViewModel.fetchUlbWiseDetails(
                                  ulbId: '',
                                );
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
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () => _ulbDetailsViewModel
                            .fetchUlbWiseDetails(ulbId: _selectedUlbId),
                        child: ListView.builder(
                                padding: const EdgeInsets.only(top: 4, bottom: 20,),
                                physics: const AlwaysScrollableScrollPhysics(
                                  parent: BouncingScrollPhysics(),
                                ),
                                itemCount: ulbList.length,
                                itemBuilder: (context, index) {
                                  final item = ulbList[index];
                                  return UlbDetailsItem(
                                    item: item,
                                    onTap: () {
                                      // Can show quick details or snackbar
                                    },
                                  );
                                },
                              ),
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

/// Backwards compatibility alias
typedef UlbWiseDetailsScreen = UlbWiseReportScreen;
