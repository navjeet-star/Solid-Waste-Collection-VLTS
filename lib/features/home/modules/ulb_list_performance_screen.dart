import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_constants.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/home/items/ulb_progress_card_item.dart';
import 'package:vlts_swc/features/home/viewModels/ulb_details_view_model.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/dropdown/common_ulb_list_dropdown.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';

class UlbListPerformanceScreen extends StatefulWidget {
  const UlbListPerformanceScreen({super.key});

  @override
  State<UlbListPerformanceScreen> createState() =>
      _UlbListPerformanceScreenState();
}

class _UlbListPerformanceScreenState extends State<UlbListPerformanceScreen> {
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
      _ulbDetailsViewModel.fetchAllUlbProgressList(ulbId: _selectedUlbId);
    });
  }

  void _onDropdownChanged(String? ulbId) {
    setState(() {
      _selectedUlbId = (ulbId == null || ulbId == CommonConstants.all) ? '' : ulbId;
    });
    _ulbDetailsViewModel.fetchAllUlbProgressList(ulbId: _selectedUlbId);
  }


  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: strings.ulbProgressReportToday,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // =========================================================
            // 1. Top Section: Grouped ULB Selector Dropdown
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
            // 2. Reactive ULB Performance Listing (Shimmer / Empty / List)
            // =========================================================
            Expanded(
              child: Obx(() {
                if (_ulbDetailsViewModel.isLoading.value) {
                  return const CommonShimmer(
                    itemCount: 8,
                    spacing: 14,
                  );
                }

                final filteredList = _ulbDetailsViewModel.allUlbProgressList.toList();

                if (_ulbDetailsViewModel.isError || filteredList.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: () => _ulbDetailsViewModel
                        .fetchAllUlbProgressList(ulbId: _selectedUlbId),
                    child: const SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(
                        parent: BouncingScrollPhysics(),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(top: 40),
                        child: CommonEmptyView(),
                      ),
                    ),
                  );
                }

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
                            '${filteredList.length} ${strings.allUlbs}',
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
                                _ulbDetailsViewModel.fetchAllUlbProgressList(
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
                            .fetchAllUlbProgressList(ulbId: _selectedUlbId),
                        child: ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                          physics: const AlwaysScrollableScrollPhysics(
                            parent: BouncingScrollPhysics(),
                          ),
                          itemCount: filteredList.length,
                          itemBuilder: (context, index) {
                            final item = filteredList[index];
                            return UlbProgressListItem(
                              item: item,
                              rank: index + 1,
                              onTap: () {},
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
