class LeaveApplication {
  final DateTime fromDate;
  final DateTime toDate;
  final bool isHalfDay;
  final String reason;
  String status;

  LeaveApplication({
    required this.fromDate,
    required this.toDate,
    required this.isHalfDay,
    required this.reason,
    required this.status,
  });
}