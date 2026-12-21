import 'package:flutter/material.dart';

/// Data model for a tab entry in [CommonTabBar].
class CommonTabItem {
  final String label;
  final IconData? icon;

  const CommonTabItem({
    required this.label,
    this.icon,
  });
}

/// Reusable segmented-style [TabBar] matching the app theme.
class CommonTabBar extends StatelessWidget {
  final TabController controller;
  final List<CommonTabItem> items;
  final ValueChanged<int>? onTap;
  final EdgeInsetsGeometry margin;
  final double tabHeight;

  const CommonTabBar({
    super.key,
    required this.controller,
    required this.items,
    this.onTap,
    this.margin = const EdgeInsets.fromLTRB(16, 10, 16, 6),
    this.tabHeight = 38,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: margin,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: colorScheme.outline.withValues(alpha: 0.16),
        ),
      ),
      child: TabBar(
        controller: controller,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        indicator: BoxDecoration(
          color: colorScheme.primary,
          borderRadius: BorderRadius.circular(10),
        ),
        labelColor: Colors.white,
        unselectedLabelColor: colorScheme.onSurfaceVariant,
        labelStyle: const TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
        ),
        onTap: onTap,
        tabs: items
            .map(
              (item) => Tab(
                height: tabHeight,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (item.icon != null) ...[
                      Icon(item.icon, size: 17),
                      const SizedBox(width: 6),
                    ],
                    Text(item.label),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
