import 'package:flutter/material.dart';
import 'package:vlts_swc/common_utils/common_constants.dart';
import 'package:vlts_swc/common_utils/decoration/common_decorations.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/extensions/Extensions.dart';
import 'package:vlts_swc/models/EmployeDetails.dart';

/// Modern employee attendance card displaying employee identity, ward badge,
/// active status accent, and a segmented 4-status selector.
class EmployeeAttendanceItem extends StatelessWidget {
  final EmployeDetails employee;
  final ValueChanged<String> onStatusChanged;

  const EmployeeAttendanceItem({
    super.key,
    required this.employee,
    required this.onStatusChanged,
  });

  static String normalizeStatus(String? status) {
    switch (status?.trim().toUpperCase()) {
      case CommonConstants.attendancePresent:
        return CommonConstants.attendancePresent;
      case CommonConstants.attendanceAbsent:
        return CommonConstants.attendanceAbsent;
      case CommonConstants.attendanceLeave:
        return CommonConstants.attendanceLeave;
      default:
        return CommonConstants.attendanceNotMarked;
    }
  }

  Color _statusColor(ColorScheme colorScheme, String status) {
    switch (normalizeStatus(status)) {
      case CommonConstants.attendancePresent:
        return colorScheme.green;
      case CommonConstants.attendanceAbsent:
        return colorScheme.red;
      case CommonConstants.attendanceLeave:
        return colorScheme.yellow;
      default:
        return colorScheme.onSurfaceVariant;
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final currentStatus = normalizeStatus(employee.attendanceStatus);
    final activeColor = _statusColor(colorScheme, currentStatus);
    final isMarked = currentStatus.isNotEmpty;
    final effectiveWardLabel = (employee.wardId?.trim().isNotEmpty ?? false)
        ? 'Ward ${employee.wardId}'
        : (employee.parkingId?.trim().isNotEmpty ?? false)
            ? 'Parking ${employee.parkingId}'
            : '-';


    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: colorScheme.cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isMarked ? activeColor.withValues(alpha: 0.45) : colorScheme.outline.withValues(alpha: 0.22),
          width: isMarked ? 1.3 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: (isMarked ? activeColor : colorScheme.shadow).withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Left status accent indicator
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 4.5,
                color: isMarked ? activeColor : colorScheme.outline.withValues(alpha: 0.25),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 13, 13, 13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header: Avatar + Name/Phone + Ward Badge
                      Row(
                        children: [
                          Stack(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: (isMarked ? activeColor : colorScheme.primary).withValues(alpha: 0.35),
                                    width: 1.5,
                                  ),
                                ),
                                child: CircleAvatar(
                                  radius: 20,
                                  backgroundColor: colorScheme.primary
                                      .withValues(alpha: 0.12),
                                  child: Text(
                                    employee.employeeName.initialsOrFallback,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 1,
                                right: 1,
                                child: Container(
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    color: activeColor,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: colorScheme.cardBg,
                                      width: 1.6,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  employee.employeeName.safeText,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: colorScheme.textTitle,
                                    letterSpacing: 0.1,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.call_rounded,
                                      size: 13,
                                      color: colorScheme.primary
                                          .withValues(alpha: 0.8),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      employee.mobileNumber.safeText,
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        color: colorScheme.textDesc,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 5,
                            ),
                            decoration: CommonDecoration.tintedBadge(
                              colorScheme.primary,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  size: 12,
                                  color: colorScheme.primary,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  effectiveWardLabel,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      Divider(
                        height: 20,
                        thickness: 0.8,
                        color: colorScheme.outline.withValues(alpha: 0.14),
                      ),

                      // Segmented 4-option attendance status bar
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.28),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: _StatusOptionPill(
                                label: strings.present,
                                icon: Icons.check_circle_rounded,
                                color: colorScheme.green,
                                isSelected: currentStatus ==
                                    CommonConstants.attendancePresent,
                                onTap: () => onStatusChanged(
                                  CommonConstants.attendancePresent,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: _StatusOptionPill(
                                label: strings.absent,
                                icon: Icons.cancel_rounded,
                                color: colorScheme.red,
                                isSelected: currentStatus ==
                                    CommonConstants.attendanceAbsent,
                                onTap: () => onStatusChanged(
                                  CommonConstants.attendanceAbsent,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: _StatusOptionPill(
                                label: strings.leave,
                                icon: Icons.event_busy_rounded,
                                color: colorScheme.yellow,
                                isSelected: currentStatus ==
                                    CommonConstants.attendanceLeave,
                                onTap: () => onStatusChanged(
                                  CommonConstants.attendanceLeave,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: _StatusOptionPill(
                                label: strings.notMarked,
                                icon: Icons.radio_button_unchecked_rounded,
                                color: colorScheme.onSurfaceVariant,
                                isSelected: currentStatus.isEmpty,
                                onTap: () => onStatusChanged(
                                  CommonConstants.attendanceNotMarked,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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

class _StatusOptionPill extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _StatusOptionPill({
    required this.label,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(9),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 7),
          decoration: BoxDecoration(
            color: isSelected
                ? color.withValues(alpha: 0.16)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: isSelected ? color : Colors.transparent,
              width: 1.2,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: color.withValues(alpha: 0.12),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16,
                color: isSelected ? color : colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 3),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? color : colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
