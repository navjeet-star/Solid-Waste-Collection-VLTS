import 'package:flutter/material.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/daily_reporting_view_model.dart';
import 'package:vlts_swc/widgets/common_text.dart';
import 'package:vlts_swc/widgets/common_text_field.dart';

/// Step 5: Activity Summary and Challenges (4 multiline inputs).
class StepFiveScreen extends StatelessWidget {
  final DailyReportingViewModel viewModel;

  const StepFiveScreen({super.key, required this.viewModel});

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
            text: strings.todaysOverallStatus,
            prefixIcon: Icons.fact_check_rounded,
            isRequired: true,
          ),
          const SizedBox(height: 6),
          CommonTextField(
            controller: viewModel.overallStatusController,
            hintText: strings.todaysOverallStatus,
            minLines: 3,
            maxLines: 5,
            keyboardType: TextInputType.multiline,
          ),
          const SizedBox(height: 14),
          CommonText(
            text: strings.challengesFaced,
            prefixIcon: Icons.warning_amber_rounded,
          ),
          const SizedBox(height: 6),
          CommonTextField(
            controller: viewModel.challengesController,
            hintText: strings.challengesFaced,
            minLines: 3,
            maxLines: 5,
            keyboardType: TextInputType.multiline,
          ),
          const SizedBox(height: 14),
          CommonText(
            text: strings.bestPractices,
            prefixIcon: Icons.star_rounded,
          ),
          const SizedBox(height: 6),
          CommonTextField(
            controller: viewModel.bestPracticesController,
            hintText: strings.bestPractices,
            minLines: 3,
            maxLines: 5,
            keyboardType: TextInputType.multiline,
          ),
          const SizedBox(height: 14),
          CommonText(
            text: strings.supportNeeded,
            prefixIcon: Icons.support_agent_rounded,
          ),
          const SizedBox(height: 6),
          CommonTextField(
            controller: viewModel.supportNeededController,
            hintText: strings.supportNeeded,
            minLines: 3,
            maxLines: 5,
            keyboardType: TextInputType.multiline,
          ),
        ],
      ),
    );
  }
}
