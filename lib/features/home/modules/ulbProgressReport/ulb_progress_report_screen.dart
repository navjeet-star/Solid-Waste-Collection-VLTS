import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_constants.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/extensions/Extensions.dart';
import 'package:vlts_swc/features/home/viewModels/ulb_details_view_model.dart';
import 'package:vlts_swc/models/UlbDetailsModel.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_date_picker.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/dropdown/common_ulb_list_dropdown.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';

class UlbProgressReportScreen extends StatefulWidget {
  const UlbProgressReportScreen({super.key});

  @override
  State<UlbProgressReportScreen> createState() =>
      _UlbProgressReportScreenState();
}

class _UlbProgressReportScreenState extends State<UlbProgressReportScreen> {
  late final UlbDetailsViewModel _ulbDetailsViewModel;

  DateTime _selectedDate = DateTime.now();
  String _selectedUlbId = '';

  @override
  void initState() {
    super.initState();
    _ulbDetailsViewModel = Get.isRegistered<UlbDetailsViewModel>()
        ? Get.find<UlbDetailsViewModel>()
        : Get.put(UlbDetailsViewModel());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _ulbDetailsViewModel.fetchUlbWiseProgressSummary(
        ulbId: _selectedUlbId,
        date: _selectedDate,
      );
    });
  }

  /// Updates selected ULB filter without calling API until Get Report is tapped.
  void _onDropdownChanged(String? ulbID) {
    setState(() {
      _selectedUlbId = (ulbID == null || ulbID == CommonConstants.all)
          ? ''
          : ulbID;
    });
  }

  /// Dedicated callback method for "Get Report"
  Future<void> _onGetReportPressed() async {
    await _ulbDetailsViewModel.fetchUlbWiseProgressSummary(
      ulbId: _selectedUlbId,
      date: _selectedDate,
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: strings.ulbProgressReport,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // =========================================================
            // 1. Top Section: Modern Filter Card (Dropdown + Date + Get Report)
            // =========================================================
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colorScheme.cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: colorScheme.outline.withValues(alpha: 0.18),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.shadow.withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        // A. Grouped ULB Selector Dropdown
                        Expanded(
                          flex: 5,
                          child: CommonUlbListDropdown<String>(
                            value: _selectedUlbId,
                            hintText: strings.selectUlb,
                            onChanged: _onDropdownChanged,
                          ),
                        ),

                        const SizedBox(width: 8),

                        // B. Common Date Picker
                        Expanded(
                          flex: 4,
                          child: CommonDatePicker(
                            selectedDate: _selectedDate,
                            lastDate: DateTime.now(),
                            onDateSelected: (newDate) {
                              setState(() {
                                _selectedDate = newDate;
                              });
                            },
                            backgroundColor: colorScheme.surfaceContainerHighest
                                .withValues(alpha: 0.35),
                            borderColor: colorScheme.outline.withValues(
                              alpha: 0.2,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // C. "Get Report" Action Button
                    CommonButton(
                      text: strings.getReport,
                      icon: Icons.query_stats_rounded,
                      height: 44,
                      onPressed: _onGetReportPressed,
                    ),
                  ],
                ),
              ),
            ),

            // =========================================================
            // 2. Reactive Summary State (Shimmer / Empty / Error / Cards)
            // =========================================================
            Expanded(
              child: Obx(() {
                if (_ulbDetailsViewModel.isLoading.value) {
                  return const CommonShimmer(itemCount: 10, spacing: 14);
                }

                final list = _ulbDetailsViewModel.ulbProgressReportList;

                if (_ulbDetailsViewModel.isError || list.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: CommonEmptyView(),
                  );
                }

                return ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding: const EdgeInsets.only(bottom: 16),
                  itemCount: list.length,
                  itemBuilder: (context, index) =>
                      _buildTelemetryCard(context, list[index]),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  /// Detailed Telemetry Card for a [UlbDetailsModel] summary item
  Widget _buildTelemetryCard(BuildContext context, UlbDetailsModel activeItem) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.cardBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: colorScheme.outline.withValues(alpha: 0.18),
          ),
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card Header: ULB Name & ULB Type Name
            Text(
              (activeItem.ulbName ?? ''),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: colorScheme.primary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              activeItem.ulbTypeName!,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: colorScheme.onSurfaceVariant,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 10),

            // Visual Coverage Gauge Banner
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        strings.coveragePercent,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        '${activeItem.routeCoveragePct.toDouble()}%',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E88E5),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (activeItem.routeCoveragePct.toDouble() / 100)
                          .clamp(0.0, 1.0),
                      minHeight: 6,
                      backgroundColor: colorScheme.outline.withValues(
                        alpha: 0.15,
                      ),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFF2E7D32),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // 13 Metrics Grid (Matching Screenshot Telemetry Grid)
            // Row 1: Wards Count & Covered Wards
            Row(
              children: [
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: '${strings.wards}',
                    value: '${activeItem.totalWards ?? 0}',
                    icon: Icons.holiday_village_rounded,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: strings.coveredWards,
                    value: '${activeItem.wardsCovered ?? 0}',
                    icon: Icons.check_circle_outline_rounded,
                    accentColor: const Color(0xFF2E7D32),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row 2: Not Covered & Total Vehicles
            Row(
              children: [
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: strings.notCovered,
                    value: '${activeItem.wardsNotCovered ?? 0}',
                    icon: Icons.highlight_off_rounded,
                    accentColor: const Color(0xFFE65100),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: strings.totalVehicles,
                    value: '${activeItem.totalVehicles ?? 0}',
                    icon: Icons.local_shipping_outlined,
                    accentColor: const Color(0xFF1565C0),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row 3: Active Vehicles & Inactive Vehicles
            Row(
              children: [
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: strings.activeVehicles,
                    value: '${activeItem.activeVehicles ?? 0}',
                    icon: Icons.directions_car_filled_rounded,
                    accentColor: const Color(0xFF2E7D32),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: strings.inactiveVehicles,
                    value: '${activeItem.notReporting ?? 0}',
                    icon: Icons.no_crash_rounded,
                    accentColor: const Color(0xFFC62828),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row 4: Never Sent Data & Reached Ward
            Row(
              children: [
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: strings.neverSentData,
                    value: '${activeItem.vehiclesNeverSentData ?? 0}',
                    icon: Icons
                        .signal_cellular_connected_no_internet_0_bar_rounded,
                    accentColor: const Color(0xFF546E7A),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: strings.reachedWard,
                    value: '${activeItem.vehiclesReachedWard ?? 0}',
                    icon: Icons.tour_rounded,
                    accentColor: const Color(0xFF3949AB),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row 5: Not Reached & Assigned Route (KM)
            Row(
              children: [
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: strings.notReached,
                    value: '${activeItem.vehiclesNotReachedWard ?? 0}',
                    icon: Icons.near_me_disabled_rounded,
                    accentColor: const Color(0xFFD81B60),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: strings.assignedRoute,
                    value: activeItem.totalAssignedRouteKm
                        .toDouble()
                        .toStringAsFixed(2),
                    icon: Icons.alt_route_rounded,
                    accentColor: const Color(0xFF00838F),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row 6: Matched Route (KM) & Uncovered Route (KM)
            Row(
              children: [
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: strings.matchedRoute,
                    value: activeItem.totalMatchedRouteKm
                        .toDouble()
                        .toStringAsFixed(2),
                    icon: Icons.route_rounded,
                    accentColor: const Color(0xFF2E7D32),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: strings.uncoveredRoute,
                    value: activeItem.uncoveredRouteKm
                        .toDouble()
                        .toStringAsFixed(2),
                    icon: Icons.linear_scale_rounded,
                    accentColor: const Color(0xFFEF6C00),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row 7: Coverage %
            Row(
              children: [
                Expanded(
                  child: _buildMetricTile(
                    context: context,
                    title: strings.coveragePercent,
                    value: activeItem.routeCoveragePct
                        .toDouble()
                        .toStringAsFixed(2),
                    icon: Icons.percent_rounded,
                    accentColor: const Color(0xFF6A1B9A),
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(child: SizedBox.shrink()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Compact, modern metric tile matching the screenshot layout
  Widget _buildMetricTile({
    required BuildContext context,
    required String title,
    required String value,
    required IconData icon,
    Color? accentColor,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = accentColor ?? colorScheme.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.15)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: colorScheme.onSurfaceVariant,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: colorScheme.blue,
            ),
          ),
        ],
      ),
    );
  }
}

/// Backwards compatibility alias
typedef UlbWiseProgressReportScreen = UlbProgressReportScreen;
