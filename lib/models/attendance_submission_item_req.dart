class AttendanceSubmissionItemReq {
  final dynamic employeeId;
  final String status;
  final String remark;
  final bool isDraft;
  final bool isFinal;

  const AttendanceSubmissionItemReq({
    required this.employeeId,
    required this.status,
    this.remark = '',
    this.isDraft = true,
    this.isFinal = false,
  });

  AttendanceSubmissionItemReq copyWith({
    bool? isDraft,
    bool? isFinal,
  }) {
    return AttendanceSubmissionItemReq(
      employeeId: employeeId,
      status: status,
      remark: remark,
      isDraft: isDraft ?? this.isDraft,
      isFinal: isFinal ?? this.isFinal,
    );
  }

  Map<String, dynamic> toJson() => {
    'EmployeeId': employeeId,
    'Status': status,
    'Remark': remark,
    'IsDraft': isDraft,
    'IsFinal': isFinal,
  };
}