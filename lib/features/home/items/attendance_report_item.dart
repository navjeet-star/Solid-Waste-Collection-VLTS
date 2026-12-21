import 'package:flutter/material.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/models/EmployeeAttendanceRecord.dart';

/// Compact card widget displaying an employee's attendance report details.
class AttendanceReportItem extends StatelessWidget {
  final EmployeeAttendanceRecord record;

  const AttendanceReportItem({
    super.key,
    required this.record,
  });

  (String label, Color color) _statusMeta(
    BuildContext context,
    String status,
  ) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    switch (status) {
      case EmployeeAttendanceRecord.statusPresent:
        return (strings.present, colorScheme.green);
      case EmployeeAttendanceRecord.statusAbsent:
        return (strings.absent, colorScheme.red);
      case EmployeeAttendanceRecord.statusLeave:
        return (strings.leave, colorScheme.yellow);
      case EmployeeAttendanceRecord.statusNotMarked:
      default:
        return (strings.notMarked, colorScheme.onSurfaceVariant);
    }
  }

  String _safeText(String? value) {
    final trimmed = value?.trim() ?? '';
    return trimmed.isEmpty ? '-' : trimmed;
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final (statusLabel, statusColor) = _statusMeta(context, record.status);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: colorScheme.cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: colorScheme.outline.withValues(alpha: 0.16),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header: Employee Name, ID & Highlighted Status Pill
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(
                  Icons.person_rounded,
                  color: colorScheme.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _safeText(record.name),
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${strings.employeeId}: ${_safeText(record.id)}',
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: statusColor.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  statusLabel,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),
          Divider(
            height: 1,
            color: colorScheme.outline.withValues(alpha: 0.12),
          ),
          const SizedBox(height: 8),

          // Row 1: Phone Number & Ward
          Row(
            children: [
              Expanded(
                child: _InfoLine(
                  icon: Icons.phone_rounded,
                  text: _safeText(record.phone),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _InfoLine(
                  icon: Icons.location_on_rounded,
                  text: _safeText(record.wardName),
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          // Row 2: C/O Name & Supervisor Name
          Row(
            children: [
              Expanded(
                child: _InfoLine(
                  icon: Icons.family_restroom_rounded,
                  text: '${strings.coName}: ${_safeText(record.coName)}',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _InfoLine(
                  icon: Icons.supervisor_account_rounded,
                  text:
                      '${strings.supervisorName}: ${_safeText(record.supervisorName)}',
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          // Row 3: Date & Time
          Row(
            children: [
              Expanded(
                child: _InfoLine(
                  icon: Icons.calendar_today_rounded,
                  text: '${strings.dateLabel}: ${_safeText(record.attendanceDate)}',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _InfoLine(
                  icon: Icons.access_time_rounded,
                  text: '${strings.timeLabel}: ${_safeText(record.attendanceTime)}',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoLine({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(
          icon,
          size: 13,
          color: colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 11.5,
              color: colorScheme.onSurfaceVariant,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
