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
  /// and [endTime] strings). Returns [AttendanceWindowStatus.withinWindow]
  /// when no attendance window is configured yet.
  static AttendanceWindowStatus getAttendanceWindowStatus({
    required DateTime now,
    List<AttendanceTimes>? attendanceTimes,
    String? startTime,
    String? endTime,
  }) {
    final firstTime = (attendanceTimes != null && attendanceTimes.isNotEmpty)
        ? attendanceTimes.first
        : null;
    final effectiveStart = (firstTime?.startTime ?? startTime ?? '').trim();
    final effectiveEnd = (firstTime?.endTime ?? endTime ?? '').trim();
    if (effectiveStart.isEmpty || effectiveEnd.isEmpty) {
      return AttendanceWindowStatus.withinWindow;
    }

    DateTime? parseToday(String raw) {
      final parts = raw.split(':');
      if (parts.length < 2) return null;
      final h = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      final s = parts.length > 2 ? (int.tryParse(parts[2]) ?? 0) : 0;
      if (h == null || m == null) return null;
      return DateTime(now.year, now.month, now.day, h, m, s);
    }

    final start = parseToday(effectiveStart);
    final end = parseToday(effectiveEnd);
    if (start == null || end == null) {
      return AttendanceWindowStatus.withinWindow;
    }
    if (now.isBefore(start)) return AttendanceWindowStatus.beforeStart;
    if (!now.isBefore(end)) return AttendanceWindowStatus.afterEnd;
    return AttendanceWindowStatus.withinWindow;
  }

  /// Extracts the date part from a space-separated [dateTime] string.
  static String extractDate(String? dateTime) {
    final trimmed = (dateTime ?? '').trim();
    if (trimmed.isEmpty) return '';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  /// Extracts the time part from a space-separated [dateTime] string.
  static String extractTime(String? dateTime) {
    final trimmed = (dateTime ?? '').trim();
    if (trimmed.isEmpty) return '';
    final parts = trimmed.split(RegExp(r'\s+'));
    return parts.length > 1 ? parts[1] : '';
  }
}