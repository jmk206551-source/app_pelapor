class LedgerModel {
  final String reportId;
  final String activityId;
  final String type;
  final DateTime time;
  final String status;
  final String hash;
  const LedgerModel({
    required this.reportId,
    required this.activityId,
    required this.type,
    required this.time,
    required this.status,
    required this.hash,
  });
}
