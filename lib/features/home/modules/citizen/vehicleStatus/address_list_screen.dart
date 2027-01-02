import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_dialog.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/features/home/items/view_address_item.dart';
import 'package:vlts_swc/features/home/viewModels/attendance_view_model.dart';
import 'package:vlts_swc/features/home/viewModels/ulb_details_view_model.dart';
import 'package:vlts_swc/models/Items.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';

class AddressModel {
  final String id;
  final String flat;
  final String area;
  final String landmark;
  final String pincode;
  final String city;
  final String ulbId;
  final String ulbName;
  final String wardId;
  final String wardName;
  final bool isDefault;

  const AddressModel({
    required this.id,
    required this.flat,
    required this.area,
    this.landmark = '',
    required this.pincode,
    required this.city,
    required this.ulbId,
    required this.ulbName,
    required this.wardId,
    required this.wardName,
    this.isDefault = false,
  });

  String get formattedAddress {
    final parts = <String>[
      if (flat.trim().isNotEmpty) flat.trim(),
      if (area.trim().isNotEmpty) area.trim(),
      if (landmark.trim().isNotEmpty) landmark.trim(),
    ];
    final cityPin = [
      if (city.trim().isNotEmpty) city.trim(),
      if (pincode.trim().isNotEmpty) pincode.trim(),
    ].join(' - ');
    if (cityPin.isNotEmpty) parts.add(cityPin);
    return parts.join(', ');
  }

  AddressModel copyWith({
    String? flat,
    String? area,
    String? landmark,
    String? pincode,
    String? city,
    String? ulbId,
    String? ulbName,
    String? wardId,
    String? wardName,
    bool? isDefault,
  }) {
    return AddressModel(
      id: id,
      flat: flat ?? this.flat,
      area: area ?? this.area,
      landmark: landmark ?? this.landmark,
      pincode: pincode ?? this.pincode,
      city: city ?? this.city,
      ulbId: ulbId ?? this.ulbId,
      ulbName: ulbName ?? this.ulbName,
      wardId: wardId ?? this.wardId,
      wardName: wardName ?? this.wardName,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'flat': flat,
        'area': area,
        'landmark': landmark,
        'pincode': pincode,
        'city': city,
        'ulbId': ulbId,
        'wardId': wardId,
        'isDefault': isDefault,
      };
}

class AddressListViewModel extends BaseViewModel {
  final RxList<AddressModel> addresses = <AddressModel>[].obs;
  final RxnString selectedAddressId = RxnString();

  AddressModel? get selectedAddress =>
      addresses.firstWhereOrNull((a) => a.id == selectedAddressId.value);

  @override
  void onInit() {
    super.onInit();
    loadAddresses();
  }

  Future<void> loadAddresses() async {
    setLoading();
    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (addresses.isEmpty) {
      addresses.assignAll(const [
        AddressModel(
          id: '1',
          flat: 'H.No. 42, Mallital Enclave',
          area: 'Near Lake Bridge Road',
          landmark: 'Opposite SBI Main Branch',
          pincode: '263001',
          city: 'Nainital',
          ulbId: '1',
          ulbName: 'Nagar Palika Parishad Nainital',
          wardId: '1',
          wardName: 'Ward 01 - Mallital',
          isDefault: true,
        ),
        AddressModel(
          id: '2',
          flat: 'Flat 304, Shivalik Residency',
          area: 'Tallital Bazaar',
          landmark: 'Near Bus Stand',
          pincode: '263002',
          city: 'Nainital',
          ulbId: '1',
          ulbName: 'Nagar Palika Parishad Nainital',
          wardId: '2',
          wardName: 'Ward 02 - Tallital',
          isDefault: false,
        ),
      ]);
    }
    selectedAddressId.value ??=
        addresses.firstWhereOrNull((a) => a.isDefault)?.id ??
            addresses.firstOrNull?.id;
    setSuccess();
  }

  void selectAddress(String id) {
    selectedAddressId.value = id;
  }

  String _resolveUlbName(String ulbId) {
    if (Get.isRegistered<UlbDetailsViewModel>()) {
      final ulb = Get.find<UlbDetailsViewModel>()
          .ulbMasterList
          .firstWhereOrNull((u) => u.ulbId == ulbId);
      if (ulb?.ulbName?.trim().isNotEmpty == true) {
        return ulb!.ulbName!.trim();
      }
    }
    return ulbId;
  }

  String _resolveWardName(String wardId) {
    final wards = Get.isRegistered<AttendanceViewModel>() &&
            Get.find<AttendanceViewModel>().wardList.isNotEmpty
        ? Get.find<AttendanceViewModel>().wardList
        : Items.defaultWards;
    final ward = wards.firstWhereOrNull((w) => w.id?.toString() == wardId);
    if (ward?.name?.trim().isNotEmpty == true) {
      return ward!.name!.trim();
    }
    return wardId;
  }

  void addOrUpdateAddress(Map<String, dynamic> data, {String? editId}) {
    final ulbId = (data['ulbId'] ?? '').toString();
    final wardId = (data['wardId'] ?? '').toString();
    final isDefault = data['isDefault'] == true;

    if (isDefault) {
      for (var i = 0; i < addresses.length; i++) {
        if (addresses[i].isDefault) {
          addresses[i] = addresses[i].copyWith(isDefault: false);
        }
      }
    }

    final model = AddressModel(
      id: editId ?? DateTime.now().millisecondsSinceEpoch.toString(),
      flat: (data['flat'] ?? '').toString(),
      area: (data['area'] ?? '').toString(),
      landmark: (data['landmark'] ?? '').toString(),
      pincode: (data['pincode'] ?? '').toString(),
      city: (data['city'] ?? '').toString(),
      ulbId: ulbId,
      ulbName: _resolveUlbName(ulbId),
      wardId: wardId,
      wardName: _resolveWardName(wardId),
      isDefault: isDefault,
    );

    if (editId != null) {
      final index = addresses.indexWhere((a) => a.id == editId);
      if (index != -1) {
        addresses[index] = model;
        selectedAddressId.value = model.id;
        return;
      }
    }
    addresses.insert(0, model);
    selectedAddressId.value = model.id;
  }

  void deleteAddress(String id) {
    addresses.removeWhere((a) => a.id == id);
    if (selectedAddressId.value == id) {
      selectedAddressId.value =
          addresses.firstWhereOrNull((a) => a.isDefault)?.id ??
              addresses.firstOrNull?.id;
    }
  }
}

class AddressListScreen extends StatefulWidget {
  const AddressListScreen({super.key});

  @override
  State<AddressListScreen> createState() => _AddressListScreenState();
}

class _AddressListScreenState extends State<AddressListScreen> {
  late final AddressListViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = Get.isRegistered<AddressListViewModel>()
        ? Get.find<AddressListViewModel>()
        : Get.put(AddressListViewModel());
  }

  Future<void> _confirmDelete(AddressModel address) async {
    final strings = context.l10n;
    final confirmed = await CommonDialog.showDeleteConfirmationDialog(
      context,
      title: strings.deleteAddressTitle,
      message: strings.deleteAddressMessage,
    );
    if (confirmed) {
      _viewModel.deleteAddress(address.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: strings.allAddresses,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header: All Addresses + Total Count + Add New Address
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
              child: Obx(
                () => Row(
                  children: [
                    Text(
                       '${strings.allAddresses} (${_viewModel.addresses.length})',
                        style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const Spacer(),
                    CommonOutlinedButton(
                      text: strings.addNewAddress,
                      icon: Icons.add_rounded,
                      height: 36,
                      textColor: colorScheme.primary,
                      borderColor: colorScheme.primary.withValues(alpha: 0.45),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),

            // Address List States
            Expanded(
              child: Obx(() {
                if (_viewModel.isLoading.value) {
                  return const CommonShimmer(
                    itemCount: 5,
                    spacing: 12,
                  );
                }

                if (_viewModel.isError || _viewModel.addresses.isEmpty) {
                  return const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                      padding: EdgeInsets.only(top: 40),
                      child: CommonEmptyView(),
                    ),
                  );
                }

                final selectedId = _viewModel.selectedAddressId.value;

                return ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
                  itemCount: _viewModel.addresses.length,
                  itemBuilder: (context, index) {
                    final address = _viewModel.addresses[index];
                    return ViewAddressItem(
                      key: ValueKey(address.id),
                      address: address,
                      isSelected: address.id == selectedId,
                      onSelect: () => _viewModel.selectAddress(address.id),
                      onGetEta: () => showToast(
                        '${strings.getEtaForAddress}: ${address.wardName}',
                      ),
                      onEdit: () => () {},
                      onDelete: () => _confirmDelete(address),
                    );
                  },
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
          ),
          child: Obx(() {
            final selected = _viewModel.selectedAddress;
            return CommonButton(
              text: strings.ok,
              height: 48,
              onPressed: selected == null
                  ? null
                  : () => Get.back(result: selected),
            );
          }),
        ),
      ),
    );
  }
}
