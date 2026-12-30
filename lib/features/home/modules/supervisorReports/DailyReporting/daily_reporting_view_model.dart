import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/base/base_view_model.dart';
import 'package:vlts_swc/l10n/app_localizations.dart';
import 'package:vlts_swc/models/Items.dart';

/// Static field configuration for Step 3: Daily Activity Statistics.
class DailyActivityStatConfig {
  final String key;
  final IconData icon;
  final bool isDecimal;
  final String Function(AppLocalizations strings) labelBuilder;

  const DailyActivityStatConfig({
    required this.key,
    required this.icon,
    required this.labelBuilder,
    this.isDecimal = false,
  });
}

/// Photo metadata model for Step 4 uploads.
class DailyReportPhoto {
  final String id;
  final String name;
  final String source;
  final DateTime capturedAt;

  const DailyReportPhoto({
    required this.id,
    required this.name,
    required this.source,
    required this.capturedAt,
  });
}

/// Centralized GetX ViewModel managing all 7 steps of [DailyReportingScreen].
class DailyReportingViewModel extends BaseViewModel {
  static const int totalSteps = 7;

  // Static dropdown options (until API integration is added)
  final List<String> ulbOptions = const <String>[
    'Nagar Nigam Dehradun',
    'Nagar Nigam Haldwani',
    'Nagar Nigam Haridwar',
    'Nagar Palika Parishad Nainital',
    'Nagar Nigam Almora',
  ];

  final List<String> districtOptions = const <String>[
    'Dehradun',
    'Nainital',
    'Haridwar',
    'Almora',
    'Udham Singh Nagar',
  ];

  final List<String> wardOptions = Items.defaultWards
      .where((ward) => (ward.id ?? '').toString().isNotEmpty)
      .map((ward) => ward.name ?? '')
      .toList();

  final List<String> assessmentOptions = const <String>[
    'Excellent',
    'Good',
    'Satisfactory',
    'Needs Improvement',
  ];

  /// Static configuration list driving Step 3's two-column statistics grid.
  static final List<DailyActivityStatConfig> statConfigs =
      <DailyActivityStatConfig>[
    DailyActivityStatConfig(
      key: 'elected_representative',
      icon: Icons.how_to_vote_rounded,
      labelBuilder: (s) => s.electedRepresentative,
    ),
    DailyActivityStatConfig(
      key: 'awareness_drives',
      icon: Icons.campaign_rounded,
      labelBuilder: (s) => s.awarenessDrives,
    ),
    DailyActivityStatConfig(
      key: 'citizens_reached',
      icon: Icons.groups_rounded,
      labelBuilder: (s) => s.citizensReached,
    ),
    DailyActivityStatConfig(
      key: 'rwas_covered',
      icon: Icons.apartment_rounded,
      labelBuilder: (s) => s.rwasCovered,
    ),
    DailyActivityStatConfig(
      key: 'households_audited',
      icon: Icons.home_work_rounded,
      labelBuilder: (s) => s.householdsAudited,
    ),
    DailyActivityStatConfig(
      key: 'fund_compliments',
      icon: Icons.volunteer_activism_rounded,
      labelBuilder: (s) => s.fundCompliments,
    ),
    DailyActivityStatConfig(
      key: 'bwg_notices',
      icon: Icons.receipt_long_rounded,
      labelBuilder: (s) => s.bwgNotices,
    ),
    DailyActivityStatConfig(
      key: 'plastic_collected_kg',
      icon: Icons.recycling_rounded,
      isDecimal: true,
      labelBuilder: (s) => s.plasticCollectedKg,
    ),
    DailyActivityStatConfig(
      key: 'trees_planted',
      icon: Icons.park_rounded,
      labelBuilder: (s) => s.treesPlanted,
    ),
    DailyActivityStatConfig(
      key: 'schools_covered',
      icon: Icons.school_rounded,
      labelBuilder: (s) => s.schoolsCovered,
    ),
    DailyActivityStatConfig(
      key: 'students_pledged',
      icon: Icons.emoji_people_rounded,
      labelBuilder: (s) => s.studentsPledged,
    ),
    DailyActivityStatConfig(
      key: 'households_billed',
      icon: Icons.receipt_rounded,
      labelBuilder: (s) => s.householdsBilled,
    ),
    DailyActivityStatConfig(
      key: 'compost_distributed',
      icon: Icons.eco_rounded,
      isDecimal: true,
      labelBuilder: (s) => s.compostDistributed,
    ),
    DailyActivityStatConfig(
      key: 'workers_trained_ppe',
      icon: Icons.engineering_rounded,
      labelBuilder: (s) => s.workersTrainedPpe,
    ),
  ];

  // Step navigation state
  final RxInt currentStep = 0.obs;
  final RxSet<int> completedSteps = <int>{}.obs;

  // Step 1: Basic Information
  final Rx<DateTime> selectedDate = DateTime.now().obs;
  final RxnString selectedUlb = RxnString();
  final RxnString selectedDistrict = RxnString();
  final TextEditingController officeNameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();

  // Step 2: Enter Activities
  final TextEditingController activitiesController = TextEditingController();

  // Step 3: Daily Activity Statistics
  late final Map<String, TextEditingController> statControllers;

  // Step 4: Ward and Location Details
  final RxnString selectedWard = RxnString();
  final TextEditingController locationController = TextEditingController();
  final RxList<DailyReportPhoto> uploadedPhotos = <DailyReportPhoto>[].obs;

  // Step 5: Activity Summary and Challenges
  final TextEditingController overallStatusController = TextEditingController();
  final TextEditingController challengesController = TextEditingController();
  final TextEditingController bestPracticesController = TextEditingController();
  final TextEditingController supportNeededController = TextEditingController();

  // Step 6: Overall Performance
  final TextEditingController totalAwarenessController =
      TextEditingController();
  final TextEditingController totalCitizensController = TextEditingController();
  final RxnString selectedAssessment = RxnString();

  // Step 7: Certification
  final RxBool isCertified = false.obs;
  final RxBool isSubmitted = false.obs;

  @override
  void onInit() {
    super.onInit();
    statControllers = <String, TextEditingController>{
      for (final config in statConfigs) config.key: TextEditingController(),
    };
  }

  @override
  void onClose() {
    officeNameController.dispose();
    mobileController.dispose();
    activitiesController.dispose();
    for (final controller in statControllers.values) {
      controller.dispose();
    }
    locationController.dispose();
    overallStatusController.dispose();
    challengesController.dispose();
    bestPracticesController.dispose();
    supportNeededController.dispose();
    totalAwarenessController.dispose();
    totalCitizensController.dispose();
    super.onClose();
  }

  void addPhoto(String source) {
    final index = uploadedPhotos.length + 1;
    final now = DateTime.now();
    uploadedPhotos.add(
      DailyReportPhoto(
        id: '${now.microsecondsSinceEpoch}_$index',
        name: '${source}_Photo_$index.jpg',
        source: source,
        capturedAt: now,
      ),
    );
  }

  void removePhoto(String id) {
    uploadedPhotos.removeWhere((photo) => photo.id == id);
  }

  String? validateStep(int step, AppLocalizations strings) {
    switch (step) {
      case 0:
        if (selectedUlb.value == null ||
            selectedDistrict.value == null ||
            officeNameController.text.trim().isEmpty) {
          return strings.pleaseCompleteRequiredStepFields;
        }
        final mobile = mobileController.text.trim();
        if (!RegExp(r'^\d{10}$').hasMatch(mobile)) {
          return strings.invalidMobileNumber;
        }
        return null;
      case 1:
        if (activitiesController.text.trim().isEmpty) {
          return strings.pleaseCompleteRequiredStepFields;
        }
        return null;
      case 2:
        return null;
      case 3:
        if (selectedWard.value == null ||
            locationController.text.trim().isEmpty) {
          return strings.pleaseCompleteRequiredStepFields;
        }
        return null;
      case 4:
        if (overallStatusController.text.trim().isEmpty) {
          return strings.pleaseCompleteRequiredStepFields;
        }
        return null;
      case 5:
        if (totalAwarenessController.text.trim().isEmpty ||
            totalCitizensController.text.trim().isEmpty ||
            selectedAssessment.value == null) {
          return strings.pleaseCompleteRequiredStepFields;
        }
        return null;
      case 6:
        if (!isCertified.value) {
          return strings.pleaseCertifyBeforeSubmit;
        }
        return null;
      default:
        return null;
    }
  }

  bool saveAndNext(AppLocalizations strings) {
    final error = validateStep(currentStep.value, strings);
    if (error != null) {
      showToast(error);
      return false;
    }
    completedSteps.add(currentStep.value);
    if (currentStep.value < totalSteps - 1) {
      currentStep.value = currentStep.value + 1;
    }
    return true;
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value = currentStep.value - 1;
    }
  }

  void goToStep(int step) {
    if (step >= 0 && step < totalSteps) {
      currentStep.value = step;
    }
  }

  bool submitReport(AppLocalizations strings) {
    for (int step = 0; step < totalSteps; step++) {
      final error = validateStep(step, strings);
      if (error != null) {
        currentStep.value = step;
        showToast(error);
        return false;
      }
    }
    completedSteps.add(totalSteps - 1);
    isSubmitted.value = true;
    showToast(strings.dailyReportSubmittedSuccess);
    return true;
  }
}
