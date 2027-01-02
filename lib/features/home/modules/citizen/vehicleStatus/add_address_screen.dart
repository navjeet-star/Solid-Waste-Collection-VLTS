import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/home/viewModels/attendance_view_model.dart';
import 'package:vlts_swc/models/Items.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_text.dart';
import 'package:vlts_swc/widgets/common_text_field.dart';
import 'package:vlts_swc/widgets/dropdown/common_ulb_list_dropdown.dart';
import 'package:vlts_swc/widgets/dropdown/common_ward_parking_list_dropdown.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final _formKey = GlobalKey<FormState>();

  final _flatController = TextEditingController();
  final _areaController = TextEditingController();
  final _landmarkController = TextEditingController();
  final _pincodeController = TextEditingController();
  final _cityController = TextEditingController();

  late final AttendanceViewModel _attendanceViewModel;

  String? _selectedUlbId;
  String? _selectedWardId;
  bool _isDefaultAddress = false;
  double? _selectedLat;
  double? _selectedLng;
  bool _isEdit = false;

  @override
  void initState() {
    super.initState();
    _attendanceViewModel = Get.isRegistered<AttendanceViewModel>()
        ? Get.find<AttendanceViewModel>()
        : Get.put(AttendanceViewModel());

    final args = Get.arguments;
    if (args is Map<String, dynamic>) {
      _isEdit = true;
      _flatController.text = (args['flat'] ?? '').toString();
      _areaController.text = (args['area'] ?? '').toString();
      _landmarkController.text = (args['landmark'] ?? '').toString();
      _pincodeController.text = (args['pincode'] ?? '').toString();
      _cityController.text = (args['city'] ?? '').toString();
      _selectedUlbId = args['ulbId']?.toString();
      _selectedWardId = args['wardId']?.toString();
      _isDefaultAddress = args['isDefault'] == true;
    }

    if (_attendanceViewModel.wardList.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _attendanceViewModel.fetchWardList();
      });
    }
  }

  @override
  void dispose() {
    _flatController.dispose();
    _areaController.dispose();
    _landmarkController.dispose();
    _pincodeController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  void _saveAddress() {
    final strings = context.l10n;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if ((_selectedUlbId ?? '').isEmpty) {
      showToast(strings.pleaseSelectUlb);
      return;
    }
    if ((_selectedWardId ?? '').isEmpty) {
      showToast(strings.pleaseSelectWard);
      return;
    }

    showToast(strings.addressSavedSuccess);
    Get.back(result: {
      'flat': _flatController.text.trim(),
      'area': _areaController.text.trim(),
      'landmark': _landmarkController.text.trim(),
      'pincode': _pincodeController.text.trim(),
      'city': _cityController.text.trim(),
      'ulbId': _selectedUlbId,
      'wardId': _selectedWardId,
      'isDefault': _isDefaultAddress,
      'lat': _selectedLat,
      'lng': _selectedLng,
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: _isEdit ? strings.editAddress : strings.addAddress,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  strings.addressEtaTrackingNote,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 10),

                // 1. Add location on map
                InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: colorScheme.primary.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.add_location_alt_rounded,
                          size: 20,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                strings.addLocationOnMap,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: colorScheme.primary,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // 2. Flat, House No., Building, Apartment
                CommonText(
                  text: strings.flatHouseBuilding,
                  isRequired: true,
                ),
                const SizedBox(height: 5),
                CommonTextField(
                  controller: _flatController,
                  hintText: strings.enterFlatHouseBuilding,
                  textInputAction: TextInputAction.next,
                ),

                const SizedBox(height: 12),

                // 3. Area, Street, Sector, Village
                CommonText(
                  text: strings.areaStreetSector,
                  isRequired: true,
                ),
                const SizedBox(height: 5),
                CommonTextField(
                  controller: _areaController,
                  hintText: strings.enterAreaStreetSector,
                  textInputAction: TextInputAction.next,
                ),

                const SizedBox(height: 12),

                // 4. Landmark
                CommonText(text: strings.landmark),
                const SizedBox(height: 5),
                CommonTextField(
                  controller: _landmarkController,
                  hintText: strings.enterLandmark,
                  textInputAction: TextInputAction.next,
                ),

                const SizedBox(height: 12),

                // 5. Pincode & 6. Town/City
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: strings.pincode,
                            isRequired: true,
                          ),
                          const SizedBox(height: 5),
                          CommonTextField(
                            controller: _pincodeController,
                            hintText: strings.enterPincode,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            maxLength: 6,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: strings.townCity,
                            isRequired: true,
                          ),
                          const SizedBox(height: 5),
                          CommonTextField(
                            controller: _cityController,
                            hintText: strings.enterTownCity,
                            textInputAction: TextInputAction.done,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // 7. ULB Dropdown
                CommonText(
                  text: strings.ulb,
                  isRequired: true,
                ),
                const SizedBox(height: 5),
                CommonUlbListDropdown<String>(
                  value: _selectedUlbId,
                  hintText: strings.selectUlb,
                  onChanged: (val) => setState(() => _selectedUlbId = val),
                ),

                const SizedBox(height: 12),

                // 8. Ward Dropdown
                CommonText(
                  text: strings.ward,
                  isRequired: true,
                ),
                const SizedBox(height: 5),
                Obx(() {
                  final wards = _attendanceViewModel.wardList
                      .where((w) => (w.id ?? '').toString().isNotEmpty)
                      .toList();
                  final effectiveList = wards.isNotEmpty
                      ? wards
                      : Items.defaultWards
                          .where((w) => (w.id ?? '').toString().isNotEmpty)
                          .toList();
                  return CommonWardParkingListDropdown(
                    value: _selectedWardId,
                    list: effectiveList,
                    hintText: strings.selectWard,
                    onChanged: (val) => setState(() => _selectedWardId = val),
                  );
                }),

                const SizedBox(height: 14),

                Row(
                  children: [
                    Checkbox(
                      value: _isDefaultAddress,
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      activeColor: colorScheme.primary,
                      onChanged: (val) {
                        setState(() => _isDefaultAddress = val ?? false);
                      },
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        strings.makeDefaultAddress,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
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
          ),
          child: CommonButton(
            text: strings.saveAddress,
            icon: Icons.check_rounded,
            height: 48,
            onPressed: _saveAddress,
          ),
        ),
      ),
    );
  }
}
