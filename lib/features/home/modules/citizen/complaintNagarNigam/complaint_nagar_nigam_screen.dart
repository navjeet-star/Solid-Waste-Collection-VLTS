import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/features/home/viewModels/attendance_view_model.dart';
import 'package:vlts_swc/features/home/viewModels/ulb_details_view_model.dart';
import 'package:vlts_swc/models/Items.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_text.dart';
import 'package:vlts_swc/widgets/common_text_field.dart';
import 'package:vlts_swc/widgets/dropdown/common_ulb_list_dropdown.dart';
import 'package:vlts_swc/widgets/dropdown/common_ward_parking_list_dropdown.dart';

class ComplaintNagarNigamViewModel extends BaseViewModel {
  late final UlbDetailsViewModel ulbViewModel;
  late final AttendanceViewModel attendanceViewModel;

  final RxnString selectedUlbId = RxnString();
  final RxnString selectedWardId = RxnString();
  final RxBool isSubmitting = false.obs;

  final TextEditingController addressController = TextEditingController();
  final TextEditingController remarksController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    ulbViewModel = Get.isRegistered<UlbDetailsViewModel>()
        ? Get.find<UlbDetailsViewModel>()
        : Get.put(UlbDetailsViewModel());
    attendanceViewModel = Get.isRegistered<AttendanceViewModel>()
        ? Get.find<AttendanceViewModel>()
        : Get.put(AttendanceViewModel());

  }

  void onUlbChanged(String? ulbId) {
    selectedUlbId.value = ulbId;
    selectedWardId.value = null;
    if ((ulbId ?? '').isNotEmpty) {
      attendanceViewModel.fetchWardList();
    }
  }

  @override
  void onClose() {
    addressController.dispose();
    remarksController.dispose();
    super.onClose();
  }
}

class ComplaintNagarNigamScreen extends StatefulWidget {
  const ComplaintNagarNigamScreen({super.key});

  @override
  State<ComplaintNagarNigamScreen> createState() => _ComplaintNagarNigamState();
}

class _ComplaintNagarNigamState extends State<ComplaintNagarNigamScreen> {
  final _formKey = GlobalKey<FormState>();
  late final ComplaintNagarNigamViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = Get.isRegistered<ComplaintNagarNigamViewModel>()
        ? Get.find<ComplaintNagarNigamViewModel>()
        : Get.put(ComplaintNagarNigamViewModel());
  }


  Future<void> _onSubmit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final strings = context.l10n;
    // final submitted = await _viewModel.submitComplaint(
    //   pleaseSelectUlbMsg: strings.pleaseSelectUlb,
    //   pleaseSelectWardMsg: strings.pleaseSelectWard,
    //   pleaseSelectPictureMsg: strings.pleaseSelectPicture,
    //   successMsg: strings.complaintSubmittedSuccess,
    // );

   // if (submitted && mounted) {
      Get.back(result: true);
   // }
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: strings.complaintNagarNigam,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. ULB Dropdown
                CommonText(
                  text: strings.ulb,
                  isRequired: true,
                ),
                const SizedBox(height: 5),
                Obx(
                  () => CommonUlbListDropdown<String>(
                    value: _viewModel.selectedUlbId.value,
                    hintText: strings.selectUlb,
                    onChanged: _viewModel.onUlbChanged,
                  ),
                ),

                const SizedBox(height: 12),

                // 2. Ward Dropdown
                CommonText(
                  text: strings.ward,
                  isRequired: true,
                ),
                const SizedBox(height: 5),
                Obx(() {
                  final wards = _viewModel.attendanceViewModel.wardList
                      .where((w) => (w.id ?? '').toString().isNotEmpty)
                      .toList();
                  final effectiveList = wards.isNotEmpty
                      ? wards
                      : Items.defaultWards
                          .where((w) => (w.id ?? '').toString().isNotEmpty)
                          .toList();
                  return CommonWardParkingListDropdown(
                    value: _viewModel.selectedWardId.value,
                    list: effectiveList,
                    hintText: strings.selectWard,
                    onChanged: (val) => _viewModel.selectedWardId.value = val,
                  );
                }),

                const SizedBox(height: 12),

                // 3. Address
                CommonText(
                  text: strings.address,
                  isRequired: true,
                ),
                const SizedBox(height: 5),
                CommonTextField(
                  controller: _viewModel.addressController,
                  hintText: strings.enterAddress,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return strings.enterAddress;
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 12),

                // 4. Enter Remarks (Multiline)
                CommonText(
                  text: strings.enterRemarks,
                  isRequired: true,
                ),
                const SizedBox(height: 5),
                CommonTextField(
                  controller: _viewModel.remarksController,
                  hintText: strings.enterComplaintDetails,
                  minLines: 4,
                  maxLines: 6,
                  textInputAction: TextInputAction.newline,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return strings.enterComplaintDetails;
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 14),

                // 5. Click Picture (Clickable Text)
                InkWell(
                  onTap: (){},
                  borderRadius: BorderRadius.circular(10),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.add_a_photo_outlined,
                          size: 20,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          strings.clickPicture,
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: colorScheme.primary,
                            decoration: TextDecoration.underline,
                            decorationColor: colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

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
          child: Obx(
            () => CommonButton(
              text: strings.submitComplaint,
              icon: Icons.send_rounded,
              height: 48,
              onPressed:(){},
            ),
          ),
        ),
      ),
    );
  }
}
