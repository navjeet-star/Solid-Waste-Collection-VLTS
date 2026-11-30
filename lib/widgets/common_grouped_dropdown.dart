import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/features/home/viewModels/home_view_model.dart';
import 'package:vlts_swc/models/UlbMasterModel.dart';


class CommonGroupedDropdown<T> extends StatefulWidget {
  final T? value;
  final ValueChanged<T?>? onChanged;
  final String hintText;

  const CommonGroupedDropdown({
    super.key,
    required this.value,
    required this.onChanged,
    required this.hintText,
  });

  @override
  State<CommonGroupedDropdown<T>> createState() =>
      _CommonGroupedDropdownState<T>();
}

class _CommonGroupedDropdownState<T> extends State<CommonGroupedDropdown<T>> {
  late final HomeViewModel _homeViewModel;

  @override
  void initState() {
    super.initState();
    _homeViewModel = Get.isRegistered<HomeViewModel>()
        ? Get.find<HomeViewModel>()
        : Get.put(HomeViewModel());

    if ( _homeViewModel.ulbMasterList.isEmpty) {
      _homeViewModel.fetchUlbNameList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => _buildDropdown(context, _resolveItems(context)));
  }

  IconData _headerIcon(UlbMasterModel item) {
    final typeId = (item.uLBTypeID ?? '').trim();
    if (typeId == '4' ) {
      return Icons.account_balance_rounded;
    }
    if (typeId == '5' ) {
      return Icons.domain_rounded;
    }
    if (typeId == '7' ) {
      return Icons.holiday_village_rounded;
    }
    return Icons.location_city_rounded;
  }

  List<UlbMasterModel> _resolveItems(BuildContext context) {
    final strings = context.l10n;
    return [
        UlbMasterModel(
          isHeader: false,
          uLBId: 'all',
          uLBName: strings.allUlb,
          uLBType: '',
        ),
      ..._homeViewModel.ulbMasterList,
    ];
  }

  Widget _buildDropdown(BuildContext context, List<UlbMasterModel> items) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final effectiveRadius = BorderRadius.circular(12);

    final hasMatchingValue = widget.value != null &&
        items.any((item) => item.isHeader != true && item.uLBId == widget.value);
    final T? effectiveValue = hasMatchingValue ? widget.value : null;

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: effectiveRadius,
        border: Border.all(
          color: colorScheme.outline.withValues(alpha: 0.25),
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: effectiveValue,
          isExpanded: true,
          dropdownColor: colorScheme.surface,
          borderRadius: effectiveRadius,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: colorScheme.onSurfaceVariant,
            size: 22,
          ),
          hint: Row(
            children: [
              Expanded(
                child: Text(
                  widget.hintText,
                  style: TextStyle(
                    fontSize: 14,
                    color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          // Custom closed-box display: shows Option label
          selectedItemBuilder: (context) {
            return items.map((item) {
              final optionLabel = item.uLBName ?? '';
              return Row(
                children: [
                  Expanded(
                    child: Text(
                      optionLabel,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              );
            }).toList();
          },
          items: items.map((item) {
            if (item.isHeader == true) {
              // ---------------- Non-selectable Category Header ----------------
              final headerTitle = (item.uLBType ?? '').trim();
              return DropdownMenuItem<T>(
                enabled: false,
                value: null,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(
                        _headerIcon(item),
                        size: 15,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          headerTitle.toUpperCase(),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.8,
                            color: colorScheme.primary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            // ---------------- Selectable Option Item ----------------
            final optionValue = (item.uLBId ?? '') as T;
            final optionLabel = item.uLBName ?? '';

            return DropdownMenuItem<T>(
              value: optionValue,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      optionLabel,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: optionValue == effectiveValue
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: optionValue == effectiveValue
                            ? colorScheme.primary
                            : colorScheme.onSurface,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: widget.onChanged,
        ),
      ),
    );
  }


}
