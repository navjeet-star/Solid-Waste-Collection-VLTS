import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/daily_reporting_view_model.dart';
import 'package:vlts_swc/widgets/common_text.dart';
import 'package:vlts_swc/widgets/common_text_field.dart';

/// Step 3: Responsive 2-column grid of numeric activity statistics
/// driven by [DailyReportingViewModel.statConfigs].
class StepThreeScreen extends StatelessWidget {
  final DailyReportingViewModel viewModel;

  const StepThreeScreen({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final configs = DailyReportingViewModel.statConfigs;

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
            text: strings.dailyActivityStatistics,
            prefixIcon: Icons.analytics_rounded,
            fontSize: 14,
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth < 300 ? 1 : 2;
              final itemWidth =
                  (constraints.maxWidth - (columns - 1) * 10) / columns;

              return Wrap(
                spacing: 10,
                runSpacing: 12,
                children: configs.map((config) {
                  return SizedBox(
                    width: itemWidth,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CommonText(
                          text: config.labelBuilder(strings),
                          prefixIcon: config.icon,
                          fontSize: 12,
                        ),
                        const SizedBox(height: 5),
                        CommonTextField(
                          controller: viewModel.statControllers[config.key],
                          hintText: config.isDecimal ? '0.0' : '0',
                          keyboardType: TextInputType.numberWithOptions(
                            decimal: config.isDecimal,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(
                                config.isDecimal
                                    ? r'^\d*\.?\d{0,2}'
                                    : r'^\d*',
                              ),
                            ),
                          ],
                          textInputAction: TextInputAction.next,
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
