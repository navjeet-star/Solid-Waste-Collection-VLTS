import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/extensions/Extensions.dart';
import 'package:vlts_swc/models/WardOption.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_bottom_sheet_with_checkbox.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_simple_dropdown.dart';
import 'package:vlts_swc/widgets/common_text.dart';
import 'package:vlts_swc/widgets/common_text_field.dart';

/// MVVM ViewModel managing form state and weight calculation for
/// [VehicleLoadEntryReport].
class VehicleLoadEntryViewModel extends BaseViewModel {
  final List<String> vehicleNumbers = const <String>[
    'UK04CA1021',
    'UK04CA1022',
    'UK07GA4412',
    'UK01TB2091',
  ];

  final List<WardOption> wards = WardOption.defaultWards
      .where((ward) => ward.id.isNotEmpty)
      .toList();

  final List<String> places = const <String>[
    'Transfer Station - Haldwani',
    'Landfill Site - Kathgodam',
    'MRF Center - Nainital',
    'Weighbridge - Almora',
  ];

  final RxnString selectedVehicleNo = RxnString();
  final RxString ulbName = 'Nagar Nigam Almora'.obs;
  final RxList<WardOption> selectedWards = <WardOption>[].obs;
  final RxnString selectedInOut = RxnString();
  final RxnString selectedPlace = RxnString();
  final RxnString emptyWeightError = RxnString();
  final RxDouble netWeight = 0.0.obs;

  void selectVehicle(String? value) {
    selectedVehicleNo.value = value;
  }

  bool isWardSelected(WardOption ward) =>
      selectedWards.any((item) => item.id == ward.id);

  void toggleWard(WardOption ward) {
    if (isWardSelected(ward)) {
      selectedWards.removeWhere((item) => item.id == ward.id);
    } else {
      selectedWards.add(ward);
    }
  }

  void removeWard(WardOption ward) {
    selectedWards.removeWhere((item) => item.id == ward.id);
  }

  void selectInOut(String? value) {
    selectedInOut.value = value;
  }

  void selectPlace(String? value) {
    selectedPlace.value = value;
  }

  /// Recalculates Net Weight = Gross Weight - Empty Weight.
  /// Prevents negative values and flags when Empty Weight exceeds Gross Weight.
  String recalculateNetWeight({
    required String grossRaw,
    required String emptyRaw,
    required String exceedErrorMessage,
  }) {
    final gross = grossRaw.toDouble(fallback: 0.0);
    final empty = emptyRaw.toDouble(fallback: 0.0);

    if (empty > gross && emptyRaw.trim().isNotEmpty) {
      emptyWeightError.value = exceedErrorMessage;
      netWeight.value = 0.0;
      return '0.00';
    }

    emptyWeightError.value = null;
    final calculated = (gross - empty).clamp(0.0, double.infinity).toDouble();
    netWeight.value = calculated;
    return calculated.toStringAsFixed(2);
  }
}

class VehicleLoadEntryReport extends StatefulWidget {
  const VehicleLoadEntryReport({super.key});

  @override
  State<VehicleLoadEntryReport> createState() =>
      _VehicleLoadEntryReportState();
}

class _VehicleLoadEntryReportState extends State<VehicleLoadEntryReport> {
  late final VehicleLoadEntryViewModel _viewModel;
  final TextEditingController _ulbController = TextEditingController();
  final TextEditingController _grossWeightController = TextEditingController();
  final TextEditingController _emptyWeightController = TextEditingController();
  final TextEditingController _netWeightController =
  TextEditingController(text: '0.00');

  final List<TextInputFormatter> _decimalFormatters = <TextInputFormatter>[
    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,3}')),
  ];

  @override
  void initState() {
    super.initState();
    _viewModel = Get.isRegistered<VehicleLoadEntryViewModel>()
        ? Get.find<VehicleLoadEntryViewModel>()
        : Get.put(VehicleLoadEntryViewModel());
    _ulbController.text = _viewModel.ulbName.value;
    _grossWeightController.addListener(_onWeightChanged);
    _emptyWeightController.addListener(_onWeightChanged);
  }

  void _onWeightChanged() {
    if (!mounted) return;
    final formatted = _viewModel.recalculateNetWeight(
      grossRaw: _grossWeightController.text,
      emptyRaw: _emptyWeightController.text,
      exceedErrorMessage: context.l10n.emptyWeightExceedsGrossError,
    );
    if (_netWeightController.text != formatted) {
      _netWeightController.text = formatted;
    }
  }

  @override
  void dispose() {
    _grossWeightController.removeListener(_onWeightChanged);
    _emptyWeightController.removeListener(_onWeightChanged);
    _ulbController.dispose();
    _grossWeightController.dispose();
    _emptyWeightController.dispose();
    _netWeightController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    final strings = context.l10n;
    if (_viewModel.selectedVehicleNo.value == null ||
        _viewModel.selectedWards.isEmpty ||
        _viewModel.selectedInOut.value == null ||
        _viewModel.selectedPlace.value == null ||
        _grossWeightController.text.trim().isEmpty ||
        _emptyWeightController.text.trim().isEmpty) {
      showToast(strings.pleaseFillRequiredFields);
      return;
    }
    if (_viewModel.emptyWeightError.value != null) {
      showToast(_viewModel.emptyWeightError.value!);
      return;
    }
    showToast(strings.weighmentSubmitted);
  }

  Future<void> _openWardMultiSelectSheet() {
    final strings = context.l10n;
    return CommonBottomSheetWithCheckbox.show<WardOption>(
      context,
      title: strings.selectWards,
      items: _viewModel.wards,
      itemLabel: (ward) => ward.name,
      selectedItems: _viewModel.selectedWards,
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final inOutOptions = <String>[strings.inOption, strings.outOption];

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: strings.vehicleLoadEntry,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Vehicle No (Dropdown)
                CommonText(
                  text: strings.vehicleNo,
                  prefixIcon: Icons.local_shipping_rounded,
                ),
                const SizedBox(height: 6),
                Obx(
                  () => CommonSimpleDropdown<String>(
                    value: _viewModel.selectedVehicleNo.value,
                    items: _viewModel.vehicleNumbers,
                    hintText: strings.selectVehicleNo,
                    prefixIcon: Icons.local_shipping_outlined,
                    height: 48,
                    backgroundColor: colorScheme.surface,
                    borderColor: colorScheme.outline.withValues(alpha: 0.4),
                    onChanged: _viewModel.selectVehicle,
                  ),
                ),

                const SizedBox(height: 14),

                // 2. ULB (Read-only TextField)
                CommonText(
                  text: strings.ulb,
                  prefixIcon: Icons.account_balance_rounded,
                ),
                const SizedBox(height: 6),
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

                const SizedBox(height: 14),

                // 3. Ward (Multi-select with Checkboxes + Chips below)
                CommonText(
                  text: strings.ward,
                  prefixIcon: Icons.location_city_rounded,
                ),
                const SizedBox(height: 6),
                Obx(() {
                  final selected = _viewModel.selectedWards;
                  final summaryText = selected.isEmpty
                      ? strings.selectWards
                      : selected.map((w) => w.name).join(', ');
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      InkWell(
                        onTap: _openWardMultiSelectSheet,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          height: 48,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: colorScheme.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: colorScheme.outline.withValues(alpha: 0.4),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 18,
                                color: colorScheme.onSurfaceVariant
                                    .withValues(alpha: 0.7),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  summaryText,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: selected.isEmpty ? colorScheme.onSurfaceVariant.withValues(alpha: 0.7) : colorScheme.onSurface,
                                    fontWeight: selected.isEmpty ? FontWeight.w400 : FontWeight.w500,
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: colorScheme.onSurfaceVariant,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (selected.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: selected
                              .map(
                                (ward) => InputChip(
                                  backgroundColor: colorScheme.primary.withValues(alpha: 0.08),
                                  side: BorderSide(color: colorScheme.primary.withValues(alpha: 0.25),),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20),),
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  visualDensity: VisualDensity.compact,
                                  label: Text(
                                    ward.name,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                  deleteIcon: Icon(
                                    Icons.close_rounded,
                                    size: 16,
                                    color: colorScheme.primary,
                                  ),
                                  onDeleted: () => _viewModel.removeWard(ward),

                                ),
                              ).toList(),
                        ),
                      ],
                    ],
                  );
                }),

                const SizedBox(height: 14),

                // In/Out Dropdown
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CommonText(
                      text: strings.inOut,
                      prefixIcon: Icons.swap_horiz_rounded,
                    ),
                    const SizedBox(height: 6),
                    Obx(() => CommonSimpleDropdown<String>(
                        value: _viewModel.selectedInOut.value,
                        items: inOutOptions,
                        hintText: strings.selectInOut,
                        prefixIcon: Icons.sync_alt_rounded,
                        height: 48,
                        backgroundColor: colorScheme.surface,
                        borderColor: colorScheme.outline.withValues(alpha: 0.4),
                        onChanged: _viewModel.selectInOut,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Place Dropdown
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CommonText(
                      text: strings.place,
                      prefixIcon: Icons.place_rounded,
                    ),
                    const SizedBox(height: 6),
                    Obx(() => CommonSimpleDropdown<String>(
                        value: _viewModel.selectedPlace.value,
                        items: _viewModel.places,
                        hintText: strings.selectPlace,
                        prefixIcon: Icons.location_searching_rounded,
                        height: 48,
                        backgroundColor: colorScheme.surface,
                        borderColor: colorScheme.outline.withValues(alpha: 0.4),
                        onChanged: _viewModel.selectPlace,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // 6. Gross Weight & 7. Empty Weight (Numeric Decimal Input)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CommonText(
                            text: strings.grossWeight,
                            prefixIcon: Icons.scale_rounded,
                          ),

                          const SizedBox(height: 6),

                          CommonTextField(
                            controller: _grossWeightController,
                            hintText: '0.00',
                            prefixIcon: Icons.monitor_weight_outlined,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: _decimalFormatters,
                            textInputAction: TextInputAction.next,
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
                            text: strings.emptyWeight,
                            prefixIcon: Icons.line_weight_rounded,
                          ),

                          const SizedBox(height: 6),

                          CommonTextField(
                            controller: _emptyWeightController,
                            hintText: '0.00',
                            prefixIcon: Icons.scale_outlined,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: _decimalFormatters,
                            textInputAction: TextInputAction.done,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // 8. Net Weight (Read-only, auto-calculated)
                CommonText(
                  text: strings.netWeight,
                  prefixIcon: Icons.calculate_rounded,
                ),

                const SizedBox(height: 6),

                CommonTextField(
                  controller: _netWeightController,
                  hintText: '0.00',
                  prefixIcon: Icons.balance_rounded,
                ),

                const SizedBox(height: 20),

                // Submit Button
                CommonButton(
                  text: strings.submit,
                  height: 48,
                  onPressed: _onSubmit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
