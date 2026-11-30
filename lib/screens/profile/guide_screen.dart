import 'package:flutter/material.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});
  Widget item(IconData icon, String title, String description) => Card(
    child: ListTile(
      leading: Icon(icon, color: const Color(0xFF176B50)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      subtitle: Text(description),
    ),
  );
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Panduan')),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        item(
          Icons.add_a_photo_outlined,
          'Membuat laporan',
          'Ambil atau pilih foto, lengkapi kategori, lokasi, dan deskripsi, lalu kirim.',
        ),
        item(
          Icons.verified_outlined,
          'Verifikasi',
          'Tinjau bukti laporan dan klaim penyelesaian yang membutuhkan opini warga.',
        ),
        item(
          Icons.how_to_vote_outlined,
          'Voting',
          'Warga terverifikasi dapat memberi satu suara per sesi pada satu laporan.',
        ),
        item(
          Icons.timeline,
          'Status laporan',
          'Menunggu, diproses, memerlukan pemeriksaan, atau selesai.',
        ),
        item(
          Icons.badge_outlined,
          'Identitas',
          'Verifikasi identitas bersifat simulasi dan menjadi syarat akses voting.',
        ),
      ],
    ),
  );
}
