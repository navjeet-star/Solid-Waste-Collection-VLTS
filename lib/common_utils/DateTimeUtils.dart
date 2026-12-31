import 'package:intl/intl.dart';
import 'package:vlts_swc/models/AttendanceTimes.dart';

enum AttendanceWindowStatus { beforeStart, withinWindow, afterEnd }

class DateTimeUtils {
  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  static String formatTime(DateTime date) {
    return DateFormat('hh:mm a').format(date);
  }

  static String formatDateTime(DateTime date) {
    return DateFormat('dd/MM/yyyy hh:mm a').format(date);
  }

  static String formatDateTimeWithSeconds(DateTime date) {
    return DateFormat('dd/MM/yyyy hh:mm:ss a').format(date);
  }

  static String formatApiDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static String formatDisplayDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  /// Evaluates [now] against [attendanceTimes] (or `HH:mm[:ss]` [startTime]
  /// and [endTime] strings, defaulting to `06:00:00` and `14:00:00`).
  static AttendanceWindowStatus getAttendanceWindowStatus({
    required DateTime now,
    List<AttendanceTimes>? attendanceTimes,
    String? startTime,
    String? endTime,
  }) {
    final firstTime = (attendanceTimes != null && attendanceTimes.isNotEmpty)
        ? attendanceTimes.first
        : null;
    final effectiveStart = firstTime?.startTime ?? startTime;
    final effectiveEnd = firstTime?.endTime ?? endTime;

    DateTime? parseToday(String raw) {
      final parts = raw.trim().split(':');
      if (parts.length < 2) return null;
      final h = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      final s = parts.length > 2 ? (int.tryParse(parts[2]) ?? 0) : 0;
      if (h == null || m == null) return null;
      return DateTime(now.year, now.month, now.day, h, m, s);
    }

    final start = parseToday(
      (effectiveStart?.trim().isNotEmpty ?? false)
          ? effectiveStart!
          : '06:00:00',
    );
    final end = parseToday(
      (effectiveEnd?.trim().isNotEmpty ?? false) ? effectiveEnd! : '14:00:00',
    );
    if (start == null || end == null) {
      return AttendanceWindowStatus.withinWindow;
    }
    if (now.isBefore(start)) return AttendanceWindowStatus.beforeStart;
    if (now.isAfter(end)) return AttendanceWindowStatus.afterEnd;
    return AttendanceWindowStatus.withinWindow;
  }
}