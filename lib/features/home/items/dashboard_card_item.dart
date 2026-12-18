import 'package:flutter/material.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/models/Items.dart';

class DashboardCardItem extends StatelessWidget {
  final Items item;
  final VoidCallback? onTap;

  const DashboardCardItem({
    super.key,
    required this.item,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.all(1),
      elevation: 1,
      color:  colorScheme.cardBg,
      shadowColor:  colorScheme.outline,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: colorScheme.outline.withValues(alpha: 0.35),
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CommonFunctions.buildNetworkIcon(
                fallbackIcon: Icons.dashboard_customize_rounded,
                iconUrl: item.icon,
                width: 24,
                height: 24,),

              Center(
                child: Text(
                  item.name ?? '',
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: colorScheme.textTitle,
                  ),
                ),
              ),
            ],
            ),
          ),
        ),
      );
  }
}
