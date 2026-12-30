import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/items/vehicle_load_report_item.dart';
import 'package:vlts_swc/models/VehicleLoadReportModel.dart';
import 'package:vlts_swc/models/Items.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_bottom_sheet_with_checkbox.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_date_picker.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';
import 'package:vlts_swc/widgets/common_simple_dropdown.dart';
import 'package:vlts_swc/widgets/common_text.dart';
import 'package:vlts_swc/widgets/common_text_field.dart';

/// MVVM ViewModel managing filters, date validation, and report records for
/// [VehicleLoadReportScreen].
class VehicleLoadReportViewModel extends BaseViewModel {
  final List<String> vehicleNumbers = const <String>[
    'UK04CA1021',
    'UK04CA1022',
    'UK07GA4412',
    'UK01TB2091',
  ];

  final List<Items> wards = Items.defaultWards
      .where((ward) => (ward.id ?? '').toString().isNotEmpty)
      .toList();

  final List<String> loadTypes = const <String>[
    'Wet Waste',
    'Dry Waste',
    'Mixed Waste',
  ];

  final List<String> places = const <String>[
    'Transfer Station - Haldwani',
    'Landfill Site - Kathgodam',
    'MRF Center - Nainital',
    'Weighbridge - Almora',
  ];

  final RxnString selectedVehicleNo = RxnString();
  final RxString ulbName = 'Nagar Nigam Almora'.obs;
  final RxList<Items> selectedWards = <Items>[].obs;
  final RxnString selectedLoadType = RxnString();
  final RxnString selectedPlace = RxnString();
  final Rx<DateTime> fromDate = DateTime.now().obs;
  final Rx<DateTime> toDate = DateTime.now().obs;

  final RxList<VehicleLoadReportModel> reportList =
      <VehicleLoadReportModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    reportList.assignAll(VehicleLoadReportModel.sampleRecords);
  }

  void selectVehicle(String? value) => selectedVehicleNo.value = value;

  void removeWard(Items ward) {
    selectedWards.removeWhere((item) => item.id == ward.id);
  }

  void selectLoadType(String? value) => selectedLoadType.value = value;

  void selectPlace(String? value) => selectedPlace.value = value;

  void updateFromDate(DateTime date) {
    fromDate.value = date;
    final fromDay = DateTime(date.year, date.month, date.day);
    final toDay = DateTime(
      toDate.value.year,
      toDate.value.month,
      toDate.value.day,
    );
    if (toDay.isBefore(fromDay)) {
      toDate.value = date;
    }
  }

  void updateToDate(DateTime date, String invalidDateMessage) {
    final fromDay = DateTime(
      fromDate.value.year,
      fromDate.value.month,
      fromDate.value.day,
    );
    final pickedDay = DateTime(date.year, date.month, date.day);
    if (pickedDay.isBefore(fromDay)) {
      showToast(invalidDateMessage);
      return;
    }
    toDate.value = date;
  }

  Future<void> getReport({required String invalidDateMessage}) async {
    final fromDay = DateTime(
      fromDate.value.year,
      fromDate.value.month,
      fromDate.value.day,
    );
    final toDay = DateTime(
      toDate.value.year,
      toDate.value.month,
      toDate.value.day,
    );
    if (toDay.isBefore(fromDay)) {
      showToast(invalidDateMessage);
      return;
    }

    setLoading();
    await Future<void>.delayed(const Duration(milliseconds: 200));

    final selectedWardNames =
        selectedWards.map((w) => w.name ?? '').where((n) => n.isNotEmpty).toSet();
    final filtered = VehicleLoadReportModel.sampleRecords.where((record) {
      if (selectedVehicleNo.value != null &&
          record.vehicleNo != selectedVehicleNo.value) {
        return false;
      }
      if (selectedLoadType.value != null &&
          record.loadType != selectedLoadType.value) {
        return false;
      }
      if (selectedPlace.value != null && record.place != selectedPlace.value) {
        return false;
      }
      if (selectedWardNames.isNotEmpty &&
          !record.wards.any(selectedWardNames.contains)) {
        return false;
      }
      return true;
    }).toList();

    reportList.assignAll(filtered);
    setSuccess();
  }
}

class VehicleLoadReportScreen extends StatefulWidget {
  const VehicleLoadReportScreen({super.key});

  @override
  State<VehicleLoadReportScreen> createState() =>
      _VehicleLoadReportScreenState();
}

class _VehicleLoadReportScreenState extends State<VehicleLoadReportScreen> {
  late final VehicleLoadReportViewModel _viewModel;
  final TextEditingController _ulbController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _viewModel = Get.isRegistered<VehicleLoadReportViewModel>()
        ? Get.find<VehicleLoadReportViewModel>()
        : Get.put(VehicleLoadReportViewModel());
    _ulbController.text = _viewModel.ulbName.value;
  }

  @override
  void dispose() {
    _ulbController.dispose();
    super.dispose();
  }

  Future<void> _openWardPicker() {
    return CommonBottomSheetWithCheckbox.show<Items>(
      context,
      title: context.l10n.selectWards,
      items: _viewModel.wards,
      itemLabel: (ward) => ward.name ?? '',
      selectedItems: _viewModel.selectedWards,
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: strings.vehicleLoadSummaryReport,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Compact Filter Card
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: colorScheme.outline.withValues(alpha: 0.16),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 1. Vehicle No & 4. Load Type
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              CommonText(
                                text: strings.vehicleNo,
                                prefixIcon: Icons.local_shipping_rounded,
                                fontSize: 12,
                              ),
                              const SizedBox(height: 5),
                              Obx(
                                () => CommonSimpleDropdown<String>(
                                  value: _viewModel.selectedVehicleNo.value,
                                  items: _viewModel.vehicleNumbers,
                                  hintText: strings.selectVehicleNo,
                                  height: 44,
                                  backgroundColor: colorScheme.surface,
                                  borderColor: colorScheme.outline
                                      .withValues(alpha: 0.35),
                                  onChanged: _viewModel.selectVehicle,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              CommonText(
                                text: strings.loadType,
                                prefixIcon: Icons.category_rounded,
                                fontSize: 12,
                              ),
                              const SizedBox(height: 5),
                              Obx(
                                () => CommonSimpleDropdown<String>(
                                  value: _viewModel.selectedLoadType.value,
                                  items: _viewModel.loadTypes,
                                  hintText: strings.selectLoadType,
                                  height: 44,
                                  backgroundColor: colorScheme.surface,
                                  borderColor: colorScheme.outline
                                      .withValues(alpha: 0.35),
                                  onChanged: _viewModel.selectLoadType,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // 2. ULB (Read-only)
                    CommonText(
                      text: strings.ulb,
                      prefixIcon: Icons.account_balance_rounded,
                      fontSize: 12,
                    ),
                    const SizedBox(height: 5),
                    FocusScope(
                      canRequestFocus: false,
                      child: IgnorePointer(
                        child: CommonTextField(
                          controller: _ulbController,
                          hintText: strings.ulb,
                          prefixIcon: Icons.account_balance_outlined,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // 3. Ward (Multi-select bottom sheet + chips)
                    CommonText(
                      text: strings.ward,
                      prefixIcon: Icons.location_city_rounded,
                      fontSize: 12,
                    ),
                    const SizedBox(height: 5),
                    Obx(() {
                      final selected = _viewModel.selectedWards;
                      final summary = selected.isEmpty
                          ? strings.selectWards
                          : selected.map((w) => w.name).join(', ');
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          InkWell(
                            onTap: _openWardPicker,
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              height: 44,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: colorScheme.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: colorScheme.outline.withValues(alpha: 0.35),),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    size: 18,
                                    color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      summary,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: selected.isEmpty ? colorScheme.onSurfaceVariant.withValues(alpha: 0.7) : colorScheme.onSurface,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    size: 20,
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (selected.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: selected
                                  .map(
                                    (ward) => InputChip(
                                      label: Text(
                                        ward.name ?? '',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: colorScheme.primary,
                                        ),
                                      ),
                                      deleteIcon: Icon(
                                        Icons.close_rounded,
                                        size: 15,
                                        color: colorScheme.primary,
                                      ),
                                      onDeleted: () => _viewModel.removeWard(ward),
                                      backgroundColor: colorScheme.primary.withValues(alpha: 0.08),
                                      side: BorderSide(color: colorScheme.primary.withValues(alpha: 0.25),),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20),),
                                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                      visualDensity: VisualDensity.compact,
                                    ),
                                  ).toList(),
                            ),
                          ],
                        ],
                      );
                    }),

                    const SizedBox(height: 10),

                    // 5. From Date & 6. To Date
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              CommonText(
                                text: strings.fromDate,
                                prefixIcon: Icons.calendar_today_rounded,
                                fontSize: 12,
                              ),
                              const SizedBox(height: 5),
                              Obx(
                                () => CommonDatePicker(
                                  selectedDate: _viewModel.fromDate.value,
                                  lastDate: DateTime.now(),
                                  dateFormatter: DateTimeUtils.formatDisplayDate,
                                  onDateSelected: _viewModel.updateFromDate,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              CommonText(
                                text: strings.toDate,
                                prefixIcon: Icons.event_rounded,
                                fontSize: 12,
                              ),
                              const SizedBox(height: 5),
                              Obx(
                                () => CommonDatePicker(
                                  selectedDate: _viewModel.toDate.value,
                                  firstDate: _viewModel.fromDate.value,
                                  lastDate: DateTime.now(),
                                  dateFormatter: DateTimeUtils.formatDisplayDate,
                                  onDateSelected: (date) => _viewModel.updateToDate(date, strings.toDateValidationError,),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // 7. Place Dropdown
                    CommonText(
                      text: strings.place,
                      prefixIcon: Icons.place_rounded,
                      fontSize: 12,
                    ),
                    const SizedBox(height: 5),
                    Obx(
                      () => CommonSimpleDropdown<String>(
                        value: _viewModel.selectedPlace.value,
                        items: _viewModel.places,
                        hintText: strings.selectPlace,
                        prefixIcon: Icons.location_searching_rounded,
                        height: 44,
                        backgroundColor: colorScheme.surface,
                        borderColor: colorScheme.outline.withValues(alpha: 0.35),
                        onChanged: _viewModel.selectPlace,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Get Report Button
                    Obx(
                      () => CommonButton(
                        text: strings.getReport,
                        height: 44,
                        font_size: 14.5,
                        onPressed: _viewModel.isLoading.value ? null : () => _viewModel.getReport(invalidDateMessage: strings.toDateValidationError,),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Total Report Count + Report List
              Obx(() {
                if (_viewModel.isLoading.value) {
                  return const CommonShimmer(
                    itemCount: 4,
                    spacing: 10,
                    shrinkWrap: true,
                  );
                }

                if (_viewModel.isError && _viewModel.reportList.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: CommonEmptyView(
                      subtitle: _viewModel.errorMessage,
                    ),
                  );
                }

                final records = _viewModel.reportList;
                if (records.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 24),
                    child: CommonEmptyView(),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8, left: 2),
                      child: Text(
                        '${strings.totalRecords}: ${records.length}',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: records.length,
                      itemBuilder: (_, index) =>
                          VehicleLoadReportItem(record: records[index]),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
