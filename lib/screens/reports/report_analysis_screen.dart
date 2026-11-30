import 'dart:io';

import 'package:flutter/material.dart';

import '../../core/constants/report_categories.dart';
import '../../models/report_model.dart';
import '../../widgets/common.dart';
import 'report_detail_screen.dart';

class ReportAnalysisScreen extends StatelessWidget {
  final ReportModel report;
  const ReportAnalysisScreen({super.key, required this.report});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Analisis bukti visual')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF7E8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            children: [
              Icon(Icons.science_outlined, color: Color(0xFFB95A00)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Simulasi frontend. Hasil berikut bukan analisis AI atau model sungguhan.',
                  style: TextStyle(fontSize: 12, color: Color(0xFF76510A)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: report.photoPath != null
              ? Image.file(
                  File(report.photoPath!),
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                )
              : Image.asset(
                  report.photoAsset ??
                      ReportCategories.imageFor(
                        report.subcategory.isNotEmpty
                            ? report.subcategory
                            : report.category,
                      ),
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
        ),
        const SizedBox(height: 14),
        StatusBadge(status: report.cv.status),
        const SizedBox(height: 14),
        Text(
          report.title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        Text(report.category),
        const SizedBox(height: 18),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _metric('Jenis terdeteksi', report.cv.detectedType),
                const Divider(),
                _metric('Confidence score', '${report.cv.confidence}%'),
                const Divider(),
                _metric('Relevansi foto', '${report.cv.relevance}%'),
                const Divider(),
                _metric('Potensi duplikasi', '${report.cv.duplicateRisk}%'),
                const Divider(),
                _metric('Status', report.cv.status),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ringkasan hasil',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Text(
                  report.cv.status == 'Valid'
                      ? 'Bukti dinilai relevan dengan kategori laporan. Hasil simulasi ini masih memerlukan verifikasi komunitas.'
                      : 'Hasil memerlukan pemeriksaan manual atau dianggap kurang relevan oleh simulasi ini.',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        PrimaryButton(
          label: 'Lanjut ke detail laporan',
          icon: Icons.arrow_forward,
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => ReportDetailScreen(report: report),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _metric(String label, String value) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: const TextStyle(color: Color(0xFF68766F))),
      Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
    ],
  );
}
