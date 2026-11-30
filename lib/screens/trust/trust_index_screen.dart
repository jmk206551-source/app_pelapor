import 'package:flutter/material.dart';

class TrustIndexScreen extends StatelessWidget {
  const TrustIndexScreen({super.key});
  Widget row(String label, String value, double progress) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: progress,
          minHeight: 7,
          borderRadius: BorderRadius.circular(10),
        ),
      ],
    ),
  );
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Civic Trust Index')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  'Skor simulasi',
                  style: TextStyle(color: Color(0xFF68766F)),
                ),
                const SizedBox(height: 8),
                const Text(
                  '82',
                  style: TextStyle(
                    fontSize: 44,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF176B50),
                  ),
                ),
                const Text(
                  'Baik',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 14),
                LinearProgressIndicator(
                  value: .82,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(10),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        row('Partisipasi', '85%', .85),
        row('Kontribusi laporan', '78%', .78),
        row('Konsistensi', '88%', .88),
        row('Aktivitas tidak biasa', 'Rendah', .18),
        const SizedBox(height: 10),
        const Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Skor ini hanya indikator partisipasi dummy. Tidak digunakan untuk penilaian individu, penegakan hukum, atau sebagai bukti manipulasi yang sebenarnya.',
            ),
          ),
        ),
      ],
    ),
  );
}
