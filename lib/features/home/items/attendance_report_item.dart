import 'package:flutter/material.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/common_utils/common_constants.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/extensions/Extensions.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/AttendanceReport/data_tile.dart';
import 'package:vlts_swc/models/EmployeDetails.dart';


class AttendanceReportItem extends StatelessWidget {
  final EmployeDetails record;
  final bool isWardTab;

  const AttendanceReportItem({
    super.key,
    required this.record,
    this.isWardTab = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final strings = context.l10n;
    final normalizedStatus = (record.attendanceStatus ?? '').trim().toUpperCase();

    final statusColor = switch (normalizedStatus) {
      CommonConstants.attendancePresent => colorScheme.green,
      CommonConstants.attendanceAbsent => colorScheme.red,
      CommonConstants.attendanceLeave => colorScheme.yellow,
      _ => colorScheme.onSurfaceVariant,
    };

    final statusLabel = switch (normalizedStatus) {
      CommonConstants.attendancePresent => strings.present,
      CommonConstants.attendanceAbsent => strings.absent,
      CommonConstants.attendanceLeave => strings.leave,
      _ => strings.notMarked,
    };

    

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.14)),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Container(
            height: 86,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 28),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  statusColor.withValues(alpha: 0.68),
                  statusColor.withValues(alpha: 0.08),
                ],
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          record.employeeName.safeText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2.5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.35),
                            width: 0.8,
                          ),
                        ),
                        child: Text(
                          record.employeeId.safeText,
                          style: const TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4,),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20),),
                  child: Text(
                    statusLabel,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 58, 10, 10),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.cardBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: DataTile(
                          icon: Icons.phone_rounded,
                          value: record.mobileNumber.safeText,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DataTile(
                          icon: Icons.location_on_rounded,
                          value: (isWardTab
                                  ? record.wardName
                                  : record.parkingName)
                              .safeText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DataTile(
                          icon: Icons.person_rounded,
                          value: record.fatherName.safeText,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DataTile(
                          icon: Icons.supervisor_account_rounded,
                          value: record.supervisorName.safeText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DataTile(
                          icon: Icons.calendar_today_rounded,
                          value: DateTimeUtils.extractDate(
                            record.attendanceDateTime,
                          ).safeText,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DataTile(
                          icon: Icons.access_time_rounded,
                          value: DateTimeUtils.extractTime(
                            record.attendanceDateTime,
                          ).safeText,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
