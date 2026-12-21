import 'package:flutter/material.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/models/SummaryReportModel.dart';

/// Compact card widget displaying an employee's attendance summary record.
class SummaryReportItem extends StatelessWidget {
  final SummaryReportModel record;

  const SummaryReportItem({
    super.key,
    required this.record,
  });

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    final srNoText = record.srNo != null ? '#${record.srNo}' : '-';
    final employeeIdText = (record.employeeId?.trim().isNotEmpty ?? false)
        ? record.employeeId!.trim()
        : '-';
    final employeeNameText = (record.employeeName?.trim().isNotEmpty ?? false)
        ? record.employeeName!.trim()
        : '-';
    final mobileText = (record.mobileNo?.trim().isNotEmpty ?? false)
        ? record.mobileNo!.trim()
        : '-';
    final wardText = (record.wardName?.trim().isNotEmpty ?? false)
        ? record.wardName!.trim()
        : '-';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: colorScheme.outline.withValues(alpha: 0.16),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header: Sr. No., Employee Name & ID, Working Days badge
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${strings.srNo} $srNoText',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.primary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      employeeNameText,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${strings.employeeId}: $employeeIdText',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.blue.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${strings.workingDays}: ${record.workingDays ?? 0}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.blue,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Meta info: Mobile No. & Ward Name
          Row(
            children: [
              Icon(
                Icons.phone_rounded,
                size: 13.5,
                color: colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 4),
              Text(
                mobileText,
                style: TextStyle(
                  fontSize: 12,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: 12),
              Icon(
                Icons.location_on_rounded,
                size: 13.5,
                color: colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  wardText,
                  style: TextStyle(
                    fontSize: 12,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Highlighted Attendance Counts Strip
          Row(
            children: [
              Expanded(
                child: _AttendanceCountBadge(
                  label: strings.present,
                  count: record.present ?? 0,
                  color: colorScheme.green,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _AttendanceCountBadge(
                  label: strings.absent,
                  count: record.absent ?? 0,
                  color: colorScheme.red,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _AttendanceCountBadge(
                  label: strings.leave,
                  count: record.leave ?? 0,
                  color: colorScheme.yellow,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _AttendanceCountBadge(
                  label: strings.unknownDays,
                  count: record.unknownDays ?? 0,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AttendanceCountBadge extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _AttendanceCountBadge({
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: color.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        children: [
          Text(
            '$count',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
