import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/app/routes/app_pages.dart';
import 'package:vlts_swc/common_utils/common_dialog.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/extensions/Extensions.dart';
import 'package:vlts_swc/features/home/items/vehicle_status_item.dart';
import 'package:vlts_swc/features/home/modules/citizen/vehicleStatus/address_list_screen.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';

class VehicleStatusModel {
  final String id;
  final String registrationNumber;
  final bool isEngineOn;
  final String vehicleStatus;
  final String currentLocation;
  final String wardId;
  final String ulbId;
  final double speedKmh;
  final int etaMinutes;
  final double distanceKm;

  const VehicleStatusModel({
    required this.id,
    required this.registrationNumber,
    required this.isEngineOn,
    required this.vehicleStatus,
    required this.currentLocation,
    required this.wardId,
    required this.ulbId,
    this.speedKmh = 0,
    required this.etaMinutes,
    required this.distanceKm,
  });

  static const List<VehicleStatusModel> sampleVehicles = [
    VehicleStatusModel(
      id: 'V01',
      registrationNumber: 'UK07GA1042',
      isEngineOn: true,
      vehicleStatus: 'Moving',
      currentLocation: 'Near Clock Tower, Rajpur Road, Dehradun',
      wardId: '1',
      ulbId: '1',
      speedKmh: 24,
      etaMinutes: 8,
      distanceKm: 1.4,
    ),
    VehicleStatusModel(
      id: 'V02',
      registrationNumber: 'UK07GA2189',
      isEngineOn: true,
      vehicleStatus: 'Idle',
      currentLocation: 'Canal Road Crossing, Jakhan, Dehradun',
      wardId: '1',
      ulbId: '1',
      speedKmh: 0,
      etaMinutes: 14,
      distanceKm: 2.6,
    ),
    VehicleStatusModel(
      id: 'V03',
      registrationNumber: 'UK07TA0934',
      isEngineOn: false,
      vehicleStatus: 'Stopped',
      currentLocation: 'GMS Road, Balliwala Chowk, Dehradun',
      wardId: '2',
      ulbId: '1',
      speedKmh: 0,
      etaMinutes: 22,
      distanceKm: 4.1,
    ),
  ];
}

class VehicleStatusViewModel extends BaseViewModel {
  final Rxn<AddressModel> selectedAddress = Rxn<AddressModel>();
  final RxList<VehicleStatusModel> vehicles = <VehicleStatusModel>[].obs;
  Worker? _addressWorker;

  @override
  void onInit() {
    super.onInit();
    _initSelectedAddress();
    fetchVehicles();
  }

  @override
  void onClose() {
    _addressWorker?.dispose();
    super.onClose();
  }

  void _initSelectedAddress() {
    final arg = Get.arguments;
    if (arg is AddressModel) {
      selectedAddress.value = arg;
      return;
    }

    final addressVm = Get.isRegistered<AddressListViewModel>()
        ? Get.find<AddressListViewModel>()
        : Get.put(AddressListViewModel());

    if (addressVm.selectedAddress != null) {
      selectedAddress.value = addressVm.selectedAddress;
      return;
    }

    _addressWorker = ever<String?>(addressVm.selectedAddressId, (_) {
      final resolved = addressVm.selectedAddress;
      if (resolved != null && selectedAddress.value?.id != resolved.id) {
        selectedAddress.value = resolved;
        fetchVehicles(showLoader: false);
      }
    });
  }

  Future<void> fetchVehicles({bool showLoader = true}) async {
    if (showLoader) setLoading();

    try {
      await Future.delayed(const Duration(milliseconds: 250));
      if (selectedAddress.value == null &&
          Get.isRegistered<AddressListViewModel>()) {
        selectedAddress.value =
            Get.find<AddressListViewModel>().selectedAddress;
      }

      final address = selectedAddress.value;
      final list = address == null
          ? <VehicleStatusModel>[]
          : VehicleStatusModel.sampleVehicles;

      vehicles.assignAll(list);
      setSuccess();
    } catch (e) {
      setError(e.toString());
    }
  }

  void updateSelectedAddress(AddressModel address) {
    selectedAddress.value = address;
    if (Get.isRegistered<AddressListViewModel>()) {
      Get.find<AddressListViewModel>().selectAddress(address.id);
    }
    fetchVehicles();
  }
}

class VehicleStatusListScreen extends StatefulWidget {
  const VehicleStatusListScreen({super.key});

  @override
  State<VehicleStatusListScreen> createState() =>
      _VehicleStatusListScreenState();
}

class _VehicleStatusListScreenState extends State<VehicleStatusListScreen> {
  late final VehicleStatusViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = Get.isRegistered<VehicleStatusViewModel>()
        ? Get.find<VehicleStatusViewModel>()
        : Get.put(VehicleStatusViewModel());
  }

  Future<void> _changeLocation() async {
    final result = await Get.toNamed(Routes.addressList);
    if (result is AddressModel) {
      _viewModel.updateSelectedAddress(result);
    }
  }

  void _openLiveTracking(VehicleStatusModel vehicle) {
    final strings = context.l10n;
    showToast('${strings.liveTracking}: ${vehicle.registrationNumber}');
  }

  void _openHistoryTracking(VehicleStatusModel vehicle) {
    final strings = context.l10n;
    showToast('${strings.historyTracking}: ${vehicle.registrationNumber}');
  }

  Future<void> _showEta(VehicleStatusModel vehicle) async {
    final strings = context.l10n;
    final address = _viewModel.selectedAddress.value;
    if (address == null) {
      showToast(strings.pleaseSelectAddressFirst);
      return;
    }

    await CommonDialog.showCriticalMessage<void>(
      context,
      title: strings.estimatedArrivalTime,
      icon: Icons.schedule_rounded,
      confirmText: strings.ok,
      message:
          '${vehicle.registrationNumber}\n'
          '~${vehicle.etaMinutes} min (${vehicle.distanceKm.toStringAsFixed(1)} km)\n\n'
          '${address.formattedAddress}',
      actionsBuilder: (ctx) => [
        SizedBox(
          width: double.infinity,
          child: CommonButton(
            text: strings.ok,
            height: 44,
            onPressed: () => Navigator.of(ctx).pop(),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: strings.vehicleStatus,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Selected Location Header
            Container(
              margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: colorScheme.cardBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: colorScheme.outline.withValues(alpha: 0.18),),
                boxShadow: [
                  BoxShadow(
                    color: colorScheme.shadow.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Obx(() {
                final address = _viewModel.selectedAddress.value;
                return Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.location_on_rounded,
                        size: 20,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            strings.selectedLocation,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            address?.formattedAddress.safeText ?? strings.selectLocation,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.textTitle,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    CommonOutlinedButton(
                      text: strings.change,
                      height: 34,
                      textColor: colorScheme.primary,
                      borderColor: colorScheme.primary.withValues(alpha: 0.45),
                      onPressed: _changeLocation,
                    ),
                  ],
                );
              }),
            ),

            // 2. Vehicle List
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => _viewModel.fetchVehicles(showLoader: false),
                child: Obx(() {
                  if (_viewModel.isLoading.value) {
                    return const CommonShimmer(
                      itemCount: 4,
                      spacing: 10,
                    );
                  }

                  if (_viewModel.isError || _viewModel.vehicles.isEmpty) {
                    return const SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(
                        parent: BouncingScrollPhysics(),
                      ),
                      padding: EdgeInsets.fromLTRB(16, 36, 16, 20),
                      child: CommonEmptyView(),
                    );
                  }

                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                    itemCount: _viewModel.vehicles.length,
                    itemBuilder: (context, index) {
                      final vehicle = _viewModel.vehicles[index];
                      return VehicleStatusItem(
                        key: ValueKey(vehicle.id),
                        vehicle: vehicle,
                        onLiveTracking: () => _openLiveTracking(vehicle),
                        onHistoryTracking: () => _openHistoryTracking(vehicle),
                        onGetEta: () => _showEta(vehicle),
                      );
                    },
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

