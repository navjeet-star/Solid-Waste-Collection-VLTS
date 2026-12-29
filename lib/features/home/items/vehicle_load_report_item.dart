import 'package:flutter/material.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/extensions/Extensions.dart';
import 'package:vlts_swc/models/VehicleLoadReportModel.dart';

/// Layered card widget displaying a Vehicle Load Summary Report record,
/// matching the
/// pastel header + inset detail panel + metric boxes style.
class VehicleLoadReportItem extends StatelessWidget {
  final VehicleLoadReportModel record;

  const VehicleLoadReportItem({
    super.key,
    required this.record,
  });

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final accentColor = colorScheme.primary;
    final wardsText =
        record.wards.isEmpty ? '-' : record.wards.join(', ');

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: colorScheme.cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colorScheme.outline.withValues(alpha: 0.14),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [
            // Soft pastel top header gradient
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 88,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      accentColor.withValues(alpha: 0.16),
                      accentColor.withValues(alpha: 0.07),
                      colorScheme.cardBg.withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header: Vehicle No & Load Type Pill
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: accentColor.withValues(alpha: 0.12),
                        child: Icon(
                          Icons.local_shipping_rounded,
                          size: 16,
                          color: accentColor,
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text(
                          record.vehicleNo.safeText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: colorScheme.textTitle,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.blue.withValues(alpha: 0.09),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: colorScheme.blue.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Text(
                          record.loadType.safeText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: colorScheme.blue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Inset Detail Panel: Highlighted ULB + compact, lighter details
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.cardBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: colorScheme.outline.withValues(alpha: 0.12),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme.shadow.withValues(alpha: 0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Highlighted ULB
                      Row(
                        children: [
                          Icon(
                            Icons.account_balance_rounded,
                            size: 15,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              record.ulb.safeText,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: colorScheme.textTitle,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      // Vertical, readable secondary info
                      _CompactMetaLine(
                        icon: Icons.location_city_outlined,
                        value: wardsText,
                        maxLines: 2,
                      ),
                      const SizedBox(height: 4),
                      _CompactMetaLine(
                        icon: Icons.place_outlined,
                        value: record.place.safeText,
                      ),
                      const SizedBox(height: 4),
                      _CompactMetaLine(
                        icon: Icons.access_time_rounded,
                        value: record.dateTime.safeText,
                      ),
                    ],
                  ),
                ),

                // Bottom 3-Section Pastel Weight Boxes
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 9),
                  child: Row(
                    children: [
                      Expanded(
                        child: _WeightMetricBox(
                          label: strings.grossWeightQtl,
                          value: record.grossWeightQtl.toStringAsFixed(2),
                          color: colorScheme.primary,
                          isHighlighted: false,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _WeightMetricBox(
                          label: strings.emptyWeightQtl,
                          value: record.emptyWeightQtl.toStringAsFixed(2),
                          color: colorScheme.onSurfaceVariant,
                          isHighlighted: false,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _WeightMetricBox(
                          label: strings.netWeightQtl,
                          value: record.netWeightQtl.toStringAsFixed(2),
                          color: colorScheme.green,
                          isHighlighted: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CompactMetaLine extends StatelessWidget {
  final IconData icon;
  final String value;
  final int maxLines;

  const _CompactMetaLine({
    required this.icon,
    required this.value,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment:
          maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.only(top: maxLines > 1 ? 1.5 : 0),
          child: Icon(
            icon,
            size: 13.5,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _WeightMetricBox extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final bool isHighlighted;

  const _WeightMetricBox({
    required this.label,
    required this.value,
    required this.color,
    required this.isHighlighted,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
      decoration: BoxDecoration(
        color: isHighlighted
            ? color.withValues(alpha: 0.10)
            : colorScheme.surfaceContainerHighest.withValues(alpha: 0.32),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isHighlighted
              ? color.withValues(alpha: 0.35)
              : colorScheme.outline.withValues(alpha: 0.16),
          width: isHighlighted ? 1.2 : 1.0,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10.5,
              height: 1.2,
              fontWeight: isHighlighted ? FontWeight.w700 : FontWeight.w600,
              color: isHighlighted ? color : colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isHighlighted) ...[
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 4),
              ],
              Flexible(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: isHighlighted ? 15.5 : 14.5,
                    fontWeight: FontWeight.w800,
                    color: isHighlighted ? color : colorScheme.textTitle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
