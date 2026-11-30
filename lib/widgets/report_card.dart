import 'dart:io';

import 'package:flutter/material.dart';

import '../core/constants/report_categories.dart';
import '../models/report_model.dart';
import 'common.dart';

class ReportCard extends StatelessWidget {
  final ReportModel report;
  final VoidCallback onTap;
  const ReportCard({super.key, required this.report, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 82,
              height: 82,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0xFFEAF0ED),
                borderRadius: BorderRadius.circular(10),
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
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          report.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                      StatusBadge(status: report.status),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    report.location,
                    style: const TextStyle(
                      color: Color(0xFF68766F),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    '${report.category} • ${_date(report.date)}',
                    style: const TextStyle(
                      color: Color(0xFF8A9691),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
  String _date(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}
