import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/daily_reporting_view_model.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/steps/step_one_screen.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/steps/step_two_screen.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/steps/step_three_screen.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/steps/step_four_screen.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/steps/step_five_screen.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/steps/step_six_screen.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/steps/step_seven_screen.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/steps/step_navigation_bar.dart';
import 'package:vlts_swc/widgets/common_app_bar.dart';

/// 7-step Daily Reporting wizard screen.
class DailyReportingScreen extends StatefulWidget {
  const DailyReportingScreen({super.key});

  @override
  State<DailyReportingScreen> createState() => _DailyReportingScreenState();
}

class _DailyReportingScreenState extends State<DailyReportingScreen> {
  late final DailyReportingViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = Get.isRegistered<DailyReportingViewModel>()
        ? Get.find<DailyReportingViewModel>()
        : Get.put(DailyReportingViewModel());
  }

  Widget _buildStepContent(int step) {
    switch (step) {
      case 0:
        return StepOneScreen(
          key: const ValueKey(0),
          viewModel: _viewModel,
        );
      case 1:
        return StepTwoScreen(
          key: const ValueKey(1),
          viewModel: _viewModel,
        );
      case 2:
        return StepThreeScreen(
          key: const ValueKey(2),
          viewModel: _viewModel,
        );
      case 3:
        return StepFourScreen(
          key: const ValueKey(3),
          viewModel: _viewModel,
        );
      case 4:
        return StepFiveScreen(
          key: const ValueKey(4),
          viewModel: _viewModel,
        );
      case 5:
        return StepSixScreen(
          key: const ValueKey(5),
          viewModel: _viewModel,
        );
      case 6:
      default:
        return StepSevenScreen(
          key: const ValueKey(6),
          viewModel: _viewModel,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final stepTitles = <String>[
      strings.stepBasicInfo,
      strings.stepActivities,
      strings.stepStatistics,
      strings.stepWardLocation,
      strings.stepSummaryChallenges,
      strings.stepPerformance,
      strings.stepCertification,
    ];

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CommonAppBar(
        title: strings.dailyReporting,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Top 7-Step Indicator
            Obx(() {
              final current = _viewModel.currentStep.value;
              final completed = _viewModel.completedSteps;

              return Container(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  border: Border(
                    bottom: BorderSide(
                      color: colorScheme.outline.withValues(alpha: 0.14),
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: List.generate(
                        DailyReportingViewModel.totalSteps,
                        (index) {
                          final isCurrent = index == current;
                          final isDone = completed.contains(index);
                          final circleColor = isCurrent
                              ? colorScheme.primary
                              : isDone
                                  ? colorScheme.primary.withValues(alpha: 0.85)
                                  : colorScheme.surfaceContainerHighest;
                          final textColor = (isCurrent || isDone)
                              ? Colors.white
                              : colorScheme.onSurfaceVariant;

                          return Expanded(
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: isDone || index < current
                                      ? () => _viewModel.goToStep(index)
                                      : null,
                                  borderRadius: BorderRadius.circular(16),
                                  child: AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 220),
                                    width: isCurrent ? 30 : 26,
                                    height: isCurrent ? 30 : 26,
                                    decoration: BoxDecoration(
                                      color: circleColor,
                                      shape: BoxShape.circle,
                                      boxShadow: isCurrent
                                          ? [
                                              BoxShadow(
                                                color: colorScheme.primary
                                                    .withValues(alpha: 0.35),
                                                blurRadius: 6,
                                                offset: const Offset(0, 2),
                                              ),
                                            ]
                                          : null,
                                    ),
                                    alignment: Alignment.center,
                                    child: isDone && !isCurrent
                                        ? const Icon(
                                            Icons.check_rounded,
                                            size: 14,
                                            color: Colors.white,
                                          )
                                        : Text(
                                            '${index + 1}',
                                            style: TextStyle(
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w700,
                                              color: textColor,
                                            ),
                                          ),
                                  ),
                                ),
                                if (index <
                                    DailyReportingViewModel.totalSteps - 1)
                                  Expanded(
                                    child: AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 220),
                                      height: 2,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 2,
                                      ),
                                      color: isDone
                                          ? colorScheme.primary
                                          : colorScheme.outline
                                              .withValues(alpha: 0.25),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${current + 1}/${DailyReportingViewModel.totalSteps} • ${stepTitles[current]}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              );
            }),

            // Active Step Form Content with Smooth Transitions
            Expanded(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                child: Obx(
                  () => AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    switchInCurve: Curves.easeOut,
                    switchOutCurve: Curves.easeIn,
                    child: _buildStepContent(_viewModel.currentStep.value),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Obx(() {
          final current = _viewModel.currentStep.value;
          final isLastStep = current == DailyReportingViewModel.totalSteps - 1;
          final canSubmit = !isLastStep || _viewModel.isCertified.value;

          return StepNavigationBar(
            showPrevious: current > 0,
            onPrevious: _viewModel.previousStep,
            primaryText:
                isLastStep ? strings.submitReport : strings.saveAndNext,
            primaryIcon: isLastStep
                ? Icons.check_circle_outline_rounded
                : Icons.arrow_forward_rounded,
            onPrimaryPressed: canSubmit
                ? () {
                    if (isLastStep) {
                      _viewModel.submitReport(strings);
                    } else {
                      _viewModel.saveAndNext(strings);
                    }
                  }
                : null,
          );
        }),
      ),
    );
  }
}
