import 'package:flutter/material.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/extensions/Extensions.dart';
import 'package:vlts_swc/features/home/modules/citizen/vehicleStatus/vehicle_status_list_screen.dart';

class VehicleStatusItem extends StatelessWidget {
  final VehicleStatusModel vehicle;
  final VoidCallback onLiveTracking;
  final VoidCallback onHistoryTracking;
  final VoidCallback onGetEta;

  const VehicleStatusItem({
    super.key,
    required this.vehicle,
    required this.onLiveTracking,
    required this.onHistoryTracking,
    required this.onGetEta,
  });

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final engineColor =
        vehicle.isEngineOn ? colorScheme.green : colorScheme.red;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 1.4,
      shadowColor: colorScheme.shadow.withValues(alpha: 0.08),
      color: colorScheme.cardBg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: colorScheme.primary.withValues(alpha: 0.35),
          width: 1.2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Registration Number + Engine & Speed Badges
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.local_shipping_rounded,
                    size: 18,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    vehicle.registrationNumber.safeText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.textTitle,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                _StatusBadge(
                  icon: Icons.power_settings_new_rounded,
                  label: vehicle.isEngineOn
                      ? strings.engineOn
                      : strings.engineOff,
                  color: engineColor,
                ),
                const SizedBox(width: 5),
                _StatusBadge(
                  icon: Icons.speed_rounded,
                  label: '${vehicle.speedKmh.toStringAsFixed(0)} km/h',
                  color: colorScheme.blue,
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Current Location
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.pin_drop_outlined,
                    size: 15,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    vehicle.currentLocation.safeText,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.35,
                      fontWeight: FontWeight.w500,
                      color: colorScheme.textDesc,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Live Tracking + History Tracking in a row, Get ETA below
            Row(
              children: [
                Expanded(
                  child: _ActionButton(
                    icon: Icons.gps_fixed_rounded,
                    label: strings.liveTracking,
                    color: colorScheme.primary,
                    onTap: onLiveTracking,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.history_rounded,
                    label: strings.historyTracking,
                    color: colorScheme.blue,
                    onTap: onHistoryTracking,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 3),
            SizedBox(
              width: double.infinity,
              child: _ActionButton(
                icon: Icons.schedule_rounded,
                label: strings.getEta,
                color: colorScheme.yellow,
                onTap: onGetEta,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        backgroundColor: color.withValues(alpha: 0.10),
        side: BorderSide(color: color.withValues(alpha: 0.45)),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        minimumSize: const Size(0, 36),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _StatusBadge({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
