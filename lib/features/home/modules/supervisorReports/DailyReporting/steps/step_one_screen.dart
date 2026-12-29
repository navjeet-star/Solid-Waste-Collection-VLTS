import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/daily_reporting_view_model.dart';
import 'package:vlts_swc/widgets/common_date_picker.dart';
import 'package:vlts_swc/widgets/common_simple_dropdown.dart';
import 'package:vlts_swc/widgets/common_text.dart';
import 'package:vlts_swc/widgets/common_text_field.dart';

/// Step 1: Basic Information (Date, ULB, District, Office/Designation, Mobile).
class StepOneScreen extends StatelessWidget {
  final DailyReportingViewModel viewModel;

  const StepOneScreen({super.key, required this.viewModel});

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
            text: strings.dateLabel,
            prefixIcon: Icons.calendar_today_rounded,
            isRequired: true,
          ),
          const SizedBox(height: 6),
          Obx(
            () => CommonDatePicker(
              selectedDate: viewModel.selectedDate.value,
              lastDate: DateTime.now(),
              dateFormatter: DateTimeUtils.formatDisplayDate,
              onDateSelected: (date) => viewModel.selectedDate.value = date,
            ),
          ),
          const SizedBox(height: 14),
          CommonText(
            text: strings.selectYourUlb,
            prefixIcon: Icons.account_balance_rounded,
            isRequired: true,
          ),
          const SizedBox(height: 6),
          Obx(
            () => CommonSimpleDropdown<String>(
              value: viewModel.selectedUlb.value,
              items: viewModel.ulbOptions,
              hintText: strings.selectYourUlb,
              prefixIcon: Icons.account_balance_outlined,
              height: 48,
              backgroundColor: colorScheme.surface,
              borderColor: colorScheme.outline.withValues(alpha: 0.4),
              onChanged: (value) => viewModel.selectedUlb.value = value,
            ),
          ),
          const SizedBox(height: 14),
          CommonText(
            text: strings.district,
            prefixIcon: Icons.map_rounded,
            isRequired: true,
          ),
          const SizedBox(height: 6),
          Obx(
            () => CommonSimpleDropdown<String>(
              value: viewModel.selectedDistrict.value,
              items: viewModel.districtOptions,
              hintText: strings.selectDistrict,
              prefixIcon: Icons.map_outlined,
              height: 48,
              backgroundColor: colorScheme.surface,
              borderColor: colorScheme.outline.withValues(alpha: 0.4),
              onChanged: (value) => viewModel.selectedDistrict.value = value,
            ),
          ),
          const SizedBox(height: 14),
          CommonText(
            text: strings.officeNameDesignation,
            prefixIcon: Icons.badge_rounded,
            isRequired: true,
          ),
          const SizedBox(height: 6),
          CommonTextField(
            controller: viewModel.officeNameController,
            hintText: strings.enterOfficeDesignation,
            prefixIcon: Icons.badge_outlined,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 14),
          CommonText(
            text: strings.mobileNumber,
            prefixIcon: Icons.phone_rounded,
            isRequired: true,
          ),
          const SizedBox(height: 6),
          CommonTextField(
            controller: viewModel.mobileController,
            hintText: strings.enterMobileNumber,
            prefixIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
    );
  }
}
