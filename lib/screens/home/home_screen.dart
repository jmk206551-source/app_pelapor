import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/app_state.dart';
import '../../widgets/common.dart';
import '../../widgets/report_card.dart';
import '../reports/report_form_screen.dart';
import '../reports/report_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFE2ECE7),
                child: Text(
                  state.user.name[0],
                  style: const TextStyle(
                    color: Color(0xFF176B50),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Selamat datang',
                      style: TextStyle(fontSize: 12, color: Color(0xFF738079)),
                    ),
                    Text(
                      state.user.name,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tidak ada notifikasi baru')),
                ),
                icon: const Icon(Icons.notifications_none_rounded),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF176B50),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Temukan masalah di lingkunganmu?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Laporkan jalan, lingkungan, fasilitas, layanan publik, dan utilitas dengan bukti visual.',
                  style: TextStyle(color: Color(0xFFDDEAE5)),
                ),
                const SizedBox(height: 14),
                ElevatedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ReportFormScreen()),
                  ),
                  icon: const Icon(Icons.add),
                  label: const Text('Buat laporan'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF176B50),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.55,
            children: [
              _stat(
                context,
                'Total laporan',
                '${state.reports.length}',
                Icons.receipt_long_outlined,
              ),
              _stat(
                context,
                'Menunggu',
                '${state.getStat('Menunggu')}',
                Icons.schedule,
              ),
              _stat(
                context,
                'Diproses',
                '${state.getStat('Diproses')}',
                Icons.engineering_outlined,
              ),
              _stat(
                context,
                'Selesai',
                '${state.getStat('Selesai')}',
                Icons.check_circle_outline,
              ),
            ],
          ),
          const SizedBox(height: 18),
          SectionTitle(
            title: 'Laporan terbaru',
            action: 'Lihat semua',
            onAction: () => state.setTab(1),
          ),
          const SizedBox(height: 8),
          ...state.reports
              .take(3)
              .map(
                (r) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ReportCard(
                    report: r,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ReportDetailScreen(report: r),
                      ),
                    ),
                  ),
                ),
              ),
          const SizedBox(height: 8),
          SectionTitle(title: 'Aktivitas verifikasi'),
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE8F1ED),
                child: Icon(
                  Icons.how_to_vote_outlined,
                  color: Color(0xFF176B50),
                ),
              ),
              title: const Text('23 suara komunitas hari ini'),
              subtitle: const Text(
                'Simulasi verifikasi laporan dan penyelesaian',
              ),
              trailing: TextButton(
                onPressed: () => state.setTab(2),
                child: const Text('Buka'),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  const Icon(
                    Icons.tips_and_updates_outlined,
                    color: Color(0xFFB95A00),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tips keselamatan',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Utamakan keselamatan. Jangan turun ke jalur aktif saat mengambil bukti foto.',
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
    );
  }

  Widget _stat(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: const Color(0xFF176B50)),
              const Spacer(),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6D7974)),
          ),
        ],
      ),
    ),
  );
}
