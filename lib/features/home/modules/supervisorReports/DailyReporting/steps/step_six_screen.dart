import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/daily_reporting_view_model.dart';
import 'package:vlts_swc/widgets/common_simple_dropdown.dart';
import 'package:vlts_swc/widgets/common_text.dart';
import 'package:vlts_swc/widgets/common_text_field.dart';

/// Step 6: Overall Performance (Awareness Drives, Citizens Reached, Self Assessment).
class StepSixScreen extends StatelessWidget {
  final DailyReportingViewModel viewModel;

  const StepSixScreen({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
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
          CommonText(
            text: strings.totalAwarenessDrives,
            prefixIcon: Icons.campaign_rounded,
            isRequired: true,
          ),
          const SizedBox(height: 6),
          CommonTextField(
            controller: viewModel.totalAwarenessController,
            hintText: '0',
            prefixIcon: Icons.campaign_outlined,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 14),
          CommonText(
            text: strings.totalCitizensReached,
            prefixIcon: Icons.groups_rounded,
            isRequired: true,
          ),
          const SizedBox(height: 6),
          CommonTextField(
            controller: viewModel.totalCitizensController,
            hintText: '0',
            prefixIcon: Icons.groups_outlined,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 14),
          CommonText(
            text: strings.ulbSelfAssessment,
            prefixIcon: Icons.assessment_rounded,
            isRequired: true,
          ),
          const SizedBox(height: 6),
          Obx(
            () => CommonSimpleDropdown<String>(
              value: viewModel.selectedAssessment.value,
              items: viewModel.assessmentOptions,
              hintText: strings.selectAssessment,
              prefixIcon: Icons.star_outline_rounded,
              height: 48,
              backgroundColor: colorScheme.surface,
              borderColor: colorScheme.outline.withValues(alpha: 0.4),
              onChanged: (value) => viewModel.selectedAssessment.value = value,
            ),
          ),
        ],
      ),
    );
  }
}
