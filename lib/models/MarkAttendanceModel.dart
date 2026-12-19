/// Four attendance status options for each employee.
enum AttendanceMarkStatus {
  present,
  absent,
  leave,
  notMarked,
}

/// Lightweight ward option for dropdown filtering.
class WardOption {
  final String id;
  final String name;

  const WardOption({
    required this.id,
    required this.name,
  });
}

/// Employee attendance record managed by `MarkAttendanceViewModel`.
class EmployeeAttendanceRecord {
  final String id;
  final String name;
  final String phone;
  final String wardId;
  final String wardName;
  final AttendanceMarkStatus status;

  const EmployeeAttendanceRecord({
    required this.id,
    required this.name,
    required this.phone,
    required this.wardId,
    required this.wardName,
    this.status = AttendanceMarkStatus.notMarked,
  });

  EmployeeAttendanceRecord copyWith({AttendanceMarkStatus? status}) {
    return EmployeeAttendanceRecord(
      id: id,
      name: name,
      phone: phone,
      wardId: wardId,
      wardName: wardName,
      status: status ?? this.status,
    );
  }
}
