import 'package:flutter/material.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/models/Items.dart';

class DashboardCardItem extends StatelessWidget {
  final Items item;
  final IconData? icon;
  final Color? accentColor;
  final VoidCallback? onTap;
  final String imagePath;

  const DashboardCardItem({
    super.key,
    required this.item,
    this.icon,
    this.accentColor,
    this.onTap,
    this.imagePath = '',
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final itemColor = accentColor ?? colorScheme.tertiary;

    return Card(
      margin: const EdgeInsets.all(1),
      elevation: 1,
      color: colorScheme.cardBg,
      shadowColor: itemColor,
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
              // Prominent clean image from URL or placeholder icon
              (item.icon?.isNotEmpty ?? false)
                  ? Image.network(
                      item.icon!,
                      width: 32,
                      height: 32,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.dashboard_customize_rounded,
                        size: 28,
                        color: colorScheme.tertiary,
                      ),
                    )
                  : Icon(
                      Icons.dashboard_customize_rounded,
                      size: 28,
                      color: colorScheme.tertiary,
                    ),

                // Title matching CommonStatCard's text size, font weight & 2-line height
                SizedBox(
                  child: Center(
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
                ),
              ],
            ),
          ),
        ),
      );
  }
}
