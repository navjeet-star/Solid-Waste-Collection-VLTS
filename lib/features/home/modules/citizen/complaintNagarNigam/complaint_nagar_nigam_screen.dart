import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/daily_reporting_view_model.dart';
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
  final Rxn<DailyReportPhoto> selectedPhoto = Rxn<DailyReportPhoto>();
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

    _initLocationData();
  }

  void _initLocationData() {
    if (ulbViewModel.ulbMasterList.isEmpty) {
      ulbViewModel.fetchUlbNameList().then((_) {
        if ((selectedUlbId.value ?? '').isEmpty &&
            ulbViewModel.ulbMasterList.isNotEmpty) {
          final firstUlb = ulbViewModel.ulbMasterList.firstWhereOrNull(
            (u) => u.isHeader != true && (u.ulbId ?? '').isNotEmpty,
          );
          if (firstUlb != null) {
            selectedUlbId.value = firstUlb.ulbId;
          }
        }
      });
    } else {
      final firstUlb = ulbViewModel.ulbMasterList.firstWhereOrNull(
        (u) => u.isHeader != true && (u.ulbId ?? '').isNotEmpty,
      );
      if (firstUlb != null) {
        selectedUlbId.value = firstUlb.ulbId;
      }
    }

    if (attendanceViewModel.wardList.isEmpty) {
      attendanceViewModel.fetchWardList();
    }
  }

  void onUlbChanged(String? ulbId) {
    selectedUlbId.value = ulbId;
    selectedWardId.value = null;
    if ((ulbId ?? '').isNotEmpty) {
      attendanceViewModel.fetchWardList();
    }
  }

  void setPhoto(String source) {
    final now = DateTime.now();
    selectedPhoto.value = DailyReportPhoto(
      id: '${now.microsecondsSinceEpoch}',
      name: '${source}_Complaint_${now.millisecondsSinceEpoch}.jpg',
      source: source,
      capturedAt: now,
    );
  }

  void removePhoto() {
    selectedPhoto.value = null;
  }

  Future<bool> submitComplaint({
    required String pleaseSelectUlbMsg,
    required String pleaseSelectWardMsg,
    required String pleaseSelectPictureMsg,
    required String successMsg,
  }) async {
    if (isSubmitting.value) return false;

    if ((selectedUlbId.value ?? '').isEmpty) {
      showToast(pleaseSelectUlbMsg);
      return false;
    }
    if ((selectedWardId.value ?? '').isEmpty) {
      showToast(pleaseSelectWardMsg);
      return false;
    }
    if (selectedPhoto.value == null) {
      showToast(pleaseSelectPictureMsg);
      return false;
    }

    isSubmitting.value = true;
    setLoading();
    try {
      await Future.delayed(const Duration(milliseconds: 400));
      setSuccess();
      showToast(successMsg);
      return true;
    } catch (e) {
      setError(e.toString());
      showToast(e.toString());
      return false;
    } finally {
      isSubmitting.value = false;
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

  Future<void> _showImageSourceSheet() async {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CommonText(
                text: strings.clickPicture,
                prefixIcon: Icons.add_a_photo_rounded,
                fontSize: 15,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: CommonOutlinedButton(
                      text: strings.camera,
                      icon: Icons.camera_alt_rounded,
                      height: 46,
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        _viewModel.setPhoto('Camera');
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CommonOutlinedButton(
                      text: strings.gallery,
                      icon: Icons.photo_library_rounded,
                      height: 46,
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        _viewModel.setPhoto('Gallery');
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onSubmit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final strings = context.l10n;
    final submitted = await _viewModel.submitComplaint(
      pleaseSelectUlbMsg: strings.pleaseSelectUlb,
      pleaseSelectWardMsg: strings.pleaseSelectWard,
      pleaseSelectPictureMsg: strings.pleaseSelectPicture,
      successMsg: strings.complaintSubmittedSuccess,
    );

    if (submitted && mounted) {
      Get.back(result: true);
    }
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
                  onTap: _showImageSourceSheet,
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

                // 6. Image Preview + Replace / Remove
                Obx(() {
                  final photo = _viewModel.selectedPhoto.value;
                  if (photo == null) return const SizedBox.shrink();

                  return Container(
                    margin: const EdgeInsets.only(top: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.cardBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: colorScheme.primary.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color:
                                    colorScheme.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                photo.source == 'Camera'
                                    ? Icons.camera_alt_rounded
                                    : Icons.photo_rounded,
                                size: 28,
                                color: colorScheme.primary,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    photo.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: colorScheme.textTitle,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    '${photo.source} • ${DateTimeUtils.formatTime(photo.capturedAt)}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: colorScheme.textDesc,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: CommonOutlinedButton(
                                text: strings.replacePicture,
                                icon: Icons.refresh_rounded,
                                height: 36,
                                textColor: colorScheme.primary,
                                borderColor:
                                    colorScheme.primary.withValues(alpha: 0.45),
                                onPressed: _showImageSourceSheet,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: CommonOutlinedButton(
                                text: strings.removePicture,
                                icon: Icons.delete_outline_rounded,
                                height: 36,
                                textColor: colorScheme.error,
                                borderColor:
                                    colorScheme.error.withValues(alpha: 0.45),
                                onPressed: _viewModel.removePhoto,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }),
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
              onPressed: _viewModel.isSubmitting.value ? null : _onSubmit,
            ),
          ),
        ),
      ),
    );
  }
}
