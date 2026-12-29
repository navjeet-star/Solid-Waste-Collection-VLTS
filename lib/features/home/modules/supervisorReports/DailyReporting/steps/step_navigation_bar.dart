import 'package:flutter/material.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/widgets/common_button.dart';

/// Consistent Previous + Save & Next / Submit navigation bar for wizard steps.
class StepNavigationBar extends StatelessWidget {
  final bool showPrevious;
  final VoidCallback? onPrevious;
  final String primaryText;
  final IconData primaryIcon;
  final VoidCallback? onPrimaryPressed;

  const StepNavigationBar({
    super.key,
    this.showPrevious = true,
    this.onPrevious,
    required this.primaryText,
    this.primaryIcon = Icons.arrow_forward_rounded,
    this.onPrimaryPressed,
  });

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.16),
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          if (showPrevious) ...[
            Expanded(
              flex: 4,
              child: CommonOutlinedButton(
                text: strings.previous,
                icon: Icons.arrow_back_rounded,
                height: 46,
                onPressed: onPrevious,
              ),
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
            flex: 6,
            child: CommonButton(
              text: primaryText,
              icon: primaryIcon,
              height: 46,
              font_size: 14.5,
              onPressed: onPrimaryPressed,
            ),
          ),
        ],
      ),
    );
  }
}
