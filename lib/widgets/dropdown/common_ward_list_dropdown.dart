import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/models/WardOption.dart';
import 'package:vlts_swc/widgets/common_simple_dropdown.dart';

/// Reusable Ward selector dropdown built on [CommonSimpleDropdown].
class CommonWardListDropdown extends StatelessWidget {
  final String? value;
  final List<WardOption> wards;
  final ValueChanged<String?> onChanged;
  final String? hintText;
  final String? allOptionLabel;
  final IconData prefixIcon;

  const CommonWardListDropdown({
    super.key,
    required this.value,
    required this.wards,
    required this.onChanged,
    this.hintText,
    this.allOptionLabel,
    this.prefixIcon = Icons.location_city_rounded,
  });

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return CommonSimpleDropdown<String>(
      value: value,
      items: wards.map((w) => w.id).toList(),
      itemLabelBuilder: (id) {
        if (id.isEmpty) return allOptionLabel ?? strings.allWards;
        final ward = wards.firstWhereOrNull((w) => w.id == id);
        return ward?.name ?? (hintText ?? strings.selectWard);
      },
      hintText: hintText ?? strings.selectWard,
      prefixIcon: prefixIcon,
      backgroundColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
      borderColor: colorScheme.outline.withValues(alpha: 0.2),
      onChanged: onChanged,
    );
  }
}
