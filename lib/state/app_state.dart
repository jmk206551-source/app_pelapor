import 'package:flutter/foundation.dart';

import '../models/user_model.dart';
import '../models/report_model.dart';
import '../models/ledger_model.dart';
import '../data/dummy_reports.dart';
import '../data/dummy_ledger.dart';

class AppState extends ChangeNotifier {
  AppUser user = AppUser(
    name: 'Pengguna Demo',
    email: 'pengguna@demo.id',
    phone: '0812 0000 0000',
  );
  final List<ReportModel> reports = getDummyReports();
  final List<LedgerModel> ledger = getDummyLedger();
  bool notificationsEnabled = true;
  final Set<String> reportVotesGiven = {};
  final Set<String> completionVotesGiven = {};
  int selectedTab = 0;

  void loginAs({required bool verified}) {
    user = AppUser(
      name: verified ? 'Dimas Pratama' : 'Pengguna Demo',
      email: verified ? 'dimas.terverifikasi@demo.id' : 'pengguna@demo.id',
      phone: verified ? '0812 8888 1234' : '0812 0000 0000',
      verified: verified,
    );
    notifyListeners();
  }

  void register(AppUser registered) {
    user = registered;
    notifyListeners();
  }

  void updateUser({
    required String name,
    required String email,
    required String phone,
  }) {
    user.name = name;
    user.email = email;
    user.phone = phone;
    notifyListeners();
  }

  void verifyIdentity() {
    user.verified = true;
    notifyListeners();
  }

  void setTab(int index) {
    selectedTab = index;
    notifyListeners();
  }

  void addReport(ReportModel report) {
    reports.insert(0, report);
    ledger.insert(
      0,
      LedgerModel(
        reportId: report.id,
        activityId:
            'ACT-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        type: 'Laporan dibuat',
        time: report.date,
        status: 'Tercatat (simulasi lokal)',
        hash: 'demo-${report.id.toLowerCase()}',
      ),
    );
    notifyListeners();
  }

  bool canVoteReport(String id) =>
      user.verified && !reportVotesGiven.contains(id);

  void voteReport(ReportModel report, String choice) {
    if (!canVoteReport(report.id) || !report.reportVotingOpen) return;
    report.reportVotes[choice] = (report.reportVotes[choice] ?? 0) + 1;
    report.reportVoteType = choice;
    reportVotesGiven.add(report.id);
    ledger.insert(
      0,
      LedgerModel(
        reportId: report.id,
        activityId:
            'ACT-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        type: 'Voting laporan: $choice',
        time: DateTime.now(),
        status: 'Berhasil (simulasi)',
        hash: 'demo-vote-${report.id.toLowerCase()}',
      ),
    );
    notifyListeners();
  }

  bool canVoteCompletion(String id) =>
      user.verified && !completionVotesGiven.contains(id);

  void voteCompletion(ReportModel report, String choice) {
    if (!canVoteCompletion(report.id) || !report.completionVotingOpen) return;
    report.completionVotes[choice] = (report.completionVotes[choice] ?? 0) + 1;
    report.completionVoteType = choice;
    completionVotesGiven.add(report.id);
    notifyListeners();
  }

  void setNotifications(bool enabled) {
    notificationsEnabled = enabled;
    notifyListeners();
  }

  int getStat(String status) => reports.where((r) => r.status == status).length;
}
