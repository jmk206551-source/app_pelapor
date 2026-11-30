import 'dart:io';

import 'package:flutter/material.dart';

import '../../core/constants/report_categories.dart';
import '../../models/report_model.dart';
import '../../widgets/common.dart';
import '../ledger/ledger_screen.dart';

class ReportDetailScreen extends StatelessWidget {
  final ReportModel report;
  const ReportDetailScreen({super.key, required this.report});
  @override
  Widget build(BuildContext context) {
    final total = report.reportVotes.values.fold(0, (a, b) => a + b);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail laporan'),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => LedgerScreen(reportId: report.id),
              ),
            ),
            icon: const Icon(Icons.receipt_long_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 220,
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: const Color(0xFFEAF0ED),
            ),
            child: report.photoPath != null
                ? Image.file(File(report.photoPath!), fit: BoxFit.cover)
                : Image.asset(
                    report.photoAsset ??
                        ReportCategories.imageFor(
                          report.subcategory.isNotEmpty
                              ? report.subcategory
                              : report.category,
                        ),
                    fit: BoxFit.cover,
                  ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  report.title,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              StatusBadge(status: report.status),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            report.id,
            style: const TextStyle(fontSize: 12, color: Color(0xFF718078)),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _row(Icons.person_outline, 'Pelapor', report.reporter),
                  _row(
                    Icons.category_outlined,
                    'Kategori utama',
                    report.mainCategory,
                  ),
                  _row(
                    Icons.label_outline,
                    'Subkategori',
                    report.subcategory.isNotEmpty
                        ? report.subcategory
                        : report.category,
                  ),
                  _row(Icons.priority_high, 'Urgensi', report.severity),
                  _row(
                    Icons.location_on_outlined,
                    'Lokasi',
                    '${report.location} • ${report.address}',
                  ),
                  _row(
                    Icons.calendar_today_outlined,
                    'Tanggal',
                    '${report.date.day}/${report.date.month}/${report.date.year}',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(report.description),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Simulasi Computer Vision',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${report.cv.detectedType} • Confidence ${report.cv.confidence}%',
                  ),
                  Text(
                    'Relevansi foto ${report.cv.relevance}% • Duplikasi ${report.cv.duplicateRisk}%',
                  ),
                  const SizedBox(height: 6),
                  StatusBadge(status: report.cv.status),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const SectionTitle(title: 'Voting verifikasi'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  _voteLine('Sesuai', report.reportVotes['sesuai'] ?? 0, total),
                  _voteLine(
                    'Tidak sesuai',
                    report.reportVotes['tidak_sesuai'] ?? 0,
                    total,
                  ),
                  _voteLine(
                    'Tidak dapat memastikan',
                    report.reportVotes['ragu'] ?? 0,
                    total,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    report.reportVotingOpen
                        ? 'Sesi voting terbuka • kuorum simulasi 20 suara'
                        : 'Sesi voting ditutup',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF68766F),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (report.afterPhotoPath != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Bukti sesudah perbaikan',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        File(report.afterPhotoPath!),
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12),
          Card(
            child: const ListTile(
              leading: Icon(Icons.timeline),
              title: Text('Timeline laporan'),
              subtitle: Text('Dibuat → Analisis → Proses/verifikasi'),
              trailing: Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: 'Buka ledger transparansi',
            icon: Icons.receipt_long_outlined,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => LedgerScreen(reportId: report.id),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(IconData icon, String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: const Color(0xFF68766F)),
        const SizedBox(width: 8),
        SizedBox(
          width: 94,
          child: Text(label, style: const TextStyle(color: Color(0xFF68766F))),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    ),
  );

  Widget _voteLine(String label, int count, int total) {
    final p = total == 0 ? 0 : (count / total * 100).round();
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(label), Text('$count ($p%)')],
          ),
          const SizedBox(height: 5),
          LinearProgressIndicator(
            value: total == 0 ? 0 : count / total,
            minHeight: 6,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }
}
