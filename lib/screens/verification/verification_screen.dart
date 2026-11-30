import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/report_model.dart';
import '../../state/app_state.dart';
import '../reports/report_detail_screen.dart';
import 'identity_verification_screen.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});
  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen>
    with SingleTickerProviderStateMixin {
  late final TabController tab;
  @override
  void initState() {
    super.initState();
    tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Verifikasi komunitas',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                  ),
                ),
                if (!state.user.verified)
                  TextButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const IdentityVerificationScreen(),
                      ),
                    ),
                    icon: const Icon(Icons.verified_user_outlined, size: 18),
                    label: const Text('Verifikasi'),
                  ),
              ],
            ),
          ),
          TabBar(
            controller: tab,
            tabs: const [
              Tab(text: 'Verifikasi laporan'),
              Tab(text: 'Penyelesaian'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: tab,
              children: [
                _reportList(context, state),
                _completionList(context, state),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _reportList(BuildContext context, AppState state) {
    final list = state.reports.where((r) => r.reportVotingOpen).toList();
    if (list.isEmpty) {
      return const Center(child: Text('Tidak ada voting laporan terbuka'));
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: list.map((r) => _voteCard(context, state, r, true)).toList(),
    );
  }

  Widget _completionList(BuildContext context, AppState state) {
    final list = state.reports.where((r) => r.completionVotingOpen).toList();
    if (list.isEmpty) {
      return const Center(
        child: Text('Belum ada klaim penyelesaian yang terbuka'),
      );
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: list.map((r) => _voteCard(context, state, r, false)).toList(),
    );
  }

  Widget _voteCard(
    BuildContext context,
    AppState state,
    ReportModel r,
    bool report,
  ) {
    final given = report ? r.reportVoteType : r.completionVoteType;
    final open = report ? r.reportVotingOpen : r.completionVotingOpen;
    final map = report ? r.reportVotes : r.completionVotes;
    final total = map.values.fold(0, (a, b) => a + b);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    r.title,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReportDetailScreen(report: r),
                    ),
                  ),
                  child: const Text('Detail'),
                ),
              ],
            ),
            Text(r.location, style: const TextStyle(color: Color(0xFF68766F))),
            const SizedBox(height: 8),
            Text('CV simulasi: ${r.cv.detectedType} • ${r.cv.confidence}%'),
            const SizedBox(height: 10),
            if (!state.user.verified)
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF7E8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.lock_outline, size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Verifikasi identitas diperlukan untuk voting.',
                      ),
                    ),
                  ],
                ),
              ),
            if (state.user.verified && given.isEmpty && open)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ElevatedButton(
                    onPressed: () => report
                        ? state.voteReport(r, 'sesuai')
                        : state.voteCompletion(r, 'sesuai'),
                    child: Text(report ? 'Sesuai' : 'Sudah diperbaiki'),
                  ),
                  OutlinedButton(
                    onPressed: () => report
                        ? state.voteReport(r, 'tidak_sesuai')
                        : state.voteCompletion(r, 'tidak_sesuai'),
                    child: Text(report ? 'Tidak sesuai' : 'Belum diperbaiki'),
                  ),
                  TextButton(
                    onPressed: () => report
                        ? state.voteReport(r, 'ragu')
                        : state.voteCompletion(r, 'ragu'),
                    child: const Text('Tidak dapat memastikan'),
                  ),
                ],
              ),
            if (given.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Suara Anda: $given',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF176B50),
                  ),
                ),
              ),
            const SizedBox(height: 10),
            ...map.entries.map((e) {
              final p = total == 0 ? 0 : (e.value / total * 100).round();
              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${e.key.replaceAll('_', ' ')} — ${e.value} suara ($p%)',
                    ),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: total == 0 ? 0 : e.value / total,
                      minHeight: 5,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ],
                ),
              );
            }),
            Text(
              open
                  ? 'Kuorum simulasi: 20 suara • Voting terbuka'
                  : 'Voting ditutup',
              style: const TextStyle(fontSize: 11, color: Color(0xFF68766F)),
            ),
          ],
        ),
      ),
    );
  }
}
