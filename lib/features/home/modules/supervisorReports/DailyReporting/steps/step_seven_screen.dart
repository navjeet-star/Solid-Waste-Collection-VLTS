import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/extensions/Extensions.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/daily_reporting_view_model.dart';
import 'package:vlts_swc/widgets/common_text.dart';

/// Step 7: Review all entered steps, accept certification, and submit report.
class StepSevenScreen extends StatelessWidget {
  final DailyReportingViewModel viewModel;

  const StepSevenScreen({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Step 1 Summary
        _ReviewSectionCard(
          title: '1. ${strings.stepBasicInfo}',
          icon: Icons.info_outline_rounded,
          onEdit: () => viewModel.goToStep(0),
          rows: [
            _ReviewRow(
              label: strings.dateLabel,
              value: DateTimeUtils.formatDisplayDate(
                viewModel.selectedDate.value,
              ),
            ),
            _ReviewRow(
              label: strings.selectYourUlb,
              value: viewModel.selectedUlb.value.safeText,
            ),
            _ReviewRow(
              label: strings.district,
              value: viewModel.selectedDistrict.value.safeText,
            ),
            _ReviewRow(
              label: strings.officeNameDesignation,
              value: viewModel.officeNameController.text.safeText,
            ),
            _ReviewRow(
              label: strings.mobileNumber,
              value: viewModel.mobileController.text.safeText,
            ),
          ],
        ),

        // Step 2 Summary
        _ReviewSectionCard(
          title: '2. ${strings.stepActivities}',
          icon: Icons.assignment_outlined,
          onEdit: () => viewModel.goToStep(1),
          rows: [
            _ReviewRow(
              label: strings.enterDailyActivities,
              value: viewModel.activitiesController.text.safeText,
            ),
          ],
        ),

        // Step 3 Summary
        _ReviewSectionCard(
          title: '3. ${strings.stepStatistics}',
          icon: Icons.analytics_outlined,
          onEdit: () => viewModel.goToStep(2),
          rows: DailyReportingViewModel.statConfigs
              .map(
                (config) => _ReviewRow(
                  label: config.labelBuilder(strings),
                  value: viewModel.statControllers[config.key]?.text
                          .orFallback(fallback: '0') ??
                      '0',
                ),
              )
              .toList(),
        ),

        // Step 4 Summary
        _ReviewSectionCard(
          title: '4. ${strings.stepWardLocation}',
          icon: Icons.location_on_outlined,
          onEdit: () => viewModel.goToStep(3),
          rows: [
            _ReviewRow(
              label: strings.selectYourWard,
              value: viewModel.selectedWard.value.safeText,
            ),
            _ReviewRow(
              label: strings.locationName,
              value: viewModel.locationController.text.safeText,
            ),
            _ReviewRow(
              label: strings.uploadedPhotos,
              value: '${viewModel.uploadedPhotos.length}',
            ),
          ],
        ),

        // Step 5 Summary
        _ReviewSectionCard(
          title: '5. ${strings.stepSummaryChallenges}',
          icon: Icons.fact_check_outlined,
          onEdit: () => viewModel.goToStep(4),
          rows: [
            _ReviewRow(
              label: strings.todaysOverallStatus,
              value: viewModel.overallStatusController.text.safeText,
            ),
            _ReviewRow(
              label: strings.challengesFaced,
              value: viewModel.challengesController.text.safeText,
            ),
            _ReviewRow(
              label: strings.bestPractices,
              value: viewModel.bestPracticesController.text.safeText,
            ),
            _ReviewRow(
              label: strings.supportNeeded,
              value: viewModel.supportNeededController.text.safeText,
            ),
          ],
        ),

        // Step 6 Summary
        _ReviewSectionCard(
          title: '6. ${strings.stepPerformance}',
          icon: Icons.assessment_outlined,
          onEdit: () => viewModel.goToStep(5),
          rows: [
            _ReviewRow(
              label: strings.totalAwarenessDrives,
              value: viewModel.totalAwarenessController.text.safeText,
            ),
            _ReviewRow(
              label: strings.totalCitizensReached,
              value: viewModel.totalCitizensController.text.safeText,
            ),
            _ReviewRow(
              label: strings.ulbSelfAssessment,
              value: viewModel.selectedAssessment.value.safeText,
            ),
          ],
        ),

        // Certification Card
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: colorScheme.primary.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: colorScheme.primary.withValues(alpha: 0.25),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CommonText(
                text: strings.stepCertification,
                prefixIcon: Icons.verified_user_rounded,
                isRequired: true,
              ),
              const SizedBox(height: 8),
              Text(
                strings.certificationStatement,
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.45,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Obx(
                () => Material(
                  type: MaterialType.transparency,
                  child: CheckboxListTile(
                    value: viewModel.isCertified.value,
                    onChanged: (checked) =>
                        viewModel.isCertified.value = checked ?? false,
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    activeColor: colorScheme.primary,
                    title: Text(
                      strings.iCertifyConfirm,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReviewSectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onEdit;
  final List<_ReviewRow> rows;

  const _ReviewSectionCard({
    required this.title,
    required this.icon,
    required this.onEdit,
    required this.rows,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: colorScheme.outline.withValues(alpha: 0.16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: colorScheme.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.textTitle,
                  ),
                ),
              ),
              InkWell(
                onTap: onEdit,
                borderRadius: BorderRadius.circular(6),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    Icons.edit_outlined,
                    size: 16,
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Divider(
            height: 1,
            color: colorScheme.outline.withValues(alpha: 0.12),
          ),
          const SizedBox(height: 6),
          ...rows,
        ],
      ),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  final String label;
  final String value;

  const _ReviewRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 6,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: colorScheme.textTitle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
