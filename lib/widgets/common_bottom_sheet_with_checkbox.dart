import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/widgets/common_button.dart';
import 'package:vlts_swc/widgets/common_text.dart';

class CommonBottomSheetWithCheckbox<T> extends StatelessWidget {
  final String title;
  final List<T> items;
  final String Function(T) itemLabel;
  final RxList<T> selectedItems;

  const CommonBottomSheetWithCheckbox({
    super.key,
    required this.title,
    required this.items,
    required this.itemLabel,
    required this.selectedItems,
  });

  static Future<void> show<T>(
      BuildContext context, {
        required String title,
        required List<T> items,
        required String Function(T) itemLabel,
        required RxList<T> selectedItems,
      }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => CommonBottomSheetWithCheckbox<T>(
        title: title,
        items: items,
        itemLabel: itemLabel,
        selectedItems: selectedItems,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(text: title, fontSize: 15),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: items.length,
                itemBuilder: (_, index) {
                  final item = items[index];

                  return Obx(() {
                    final checked = selectedItems.contains(item);

                    return CheckboxListTile(
                      value: checked,
                      dense: true,
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      activeColor: colorScheme.primary,
                      title: Text(
                        itemLabel(item),
                        style: TextStyle(
                          fontSize: 13.5,
                          color: colorScheme.onSurface,
                          fontWeight: checked
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                      ),
                      onChanged: (_) {
                        if (checked) {
                          selectedItems.remove(item);
                        } else {
                          selectedItems.add(item);
                        }
                      },
                    );
                  });
                },
              ),
            ),
            const SizedBox(height: 12),
            CommonButton(
              text: context.l10n.done,
              height: 44,
              onPressed: () => Get.back(),
            ),
          ],
        ),
      ),
    );
  }
}