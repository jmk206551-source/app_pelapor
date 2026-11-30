import 'package:flutter/material.dart';

import '../../widgets/common.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang CivicLens')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(child: AppLogo(size: 72)),
          const SizedBox(height: 14),
          const Center(
            child: Text(
              'CivicLens',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(height: 6),
          const Center(child: Text('Prototype pelaporan kerusakan jalan')),
          const SizedBox(height: 20),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'CivicLens membantu masyarakat melaporkan berbagai permasalahan daerah, memantau status, berpartisipasi dalam verifikasi, dan melihat transparansi proses.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Tiga lapis simulasi',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const Card(
            child: ListTile(
              leading: Icon(Icons.visibility_outlined),
              title: Text('Computer Vision'),
              subtitle: Text(
                'Simulasi pemeriksaan bukti visual dan duplikasi.',
              ),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.receipt_long_outlined),
              title: Text('Integritas identitas'),
              subtitle: Text(
                'Simulasi kredensial, pembatasan voting, dan ledger aktivitas.',
              ),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.groups_outlined),
              title: Text('Verifikasi komunitas'),
              subtitle: Text(
                'Simulasi suara warga untuk laporan dan penyelesaian.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Aplikasi ini sepenuhnya frontend dan tidak terhubung ke backend, Firebase, API, atau layanan autentikasi. Semua data bersifat dummy dan lokal.',
            style: TextStyle(color: Color(0xFF68766F)),
          ),
        ],
      ),
    );
  }
}
