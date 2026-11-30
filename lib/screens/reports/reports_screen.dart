import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/report_categories.dart';
import '../../state/app_state.dart';
import '../../widgets/report_card.dart';
import 'report_detail_screen.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});
  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  String status = 'Semua';
  String mainCategory = 'Semua';
  String subcategory = 'Semua';
  final search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final all = context.watch<AppState>().reports;
    final subcategories = mainCategory == 'Semua'
        ? const <String>[]
        : ReportCategories.groups[mainCategory] ?? const <String>[];
    final list = all.where((r) {
      final query = search.text.toLowerCase();
      return (status == 'Semua' || r.status == status) &&
          (mainCategory == 'Semua' || r.mainCategory == mainCategory) &&
          (subcategory == 'Semua' ||
              r.subcategory == subcategory ||
              r.category == subcategory) &&
          (query.isEmpty ||
              r.title.toLowerCase().contains(query) ||
              r.location.toLowerCase().contains(query) ||
              r.category.toLowerCase().contains(query));
    }).toList();

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
            child: TextField(
              controller: search,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                hintText: 'Cari laporan atau lokasi',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                DropdownButton<String>(
                  value: status,
                  onChanged: (v) => setState(() => status = v!),
                  items: ['Semua', 'Menunggu', 'Diproses', 'Selesai']
                      .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                      .toList(),
                ),
                const SizedBox(width: 12),
                DropdownButton<String>(
                  value: mainCategory,
                  onChanged: (v) => setState(() {
                    mainCategory = v!;
                    subcategory = 'Semua';
                  }),
                  items: ['Semua', ...ReportCategories.groups.keys]
                      .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                      .toList(),
                ),
                if (mainCategory != 'Semua') ...[
                  const SizedBox(width: 12),
                  DropdownButton<String>(
                    value: subcategory,
                    onChanged: (v) => setState(() => subcategory = v!),
                    items: ['Semua', ...subcategories]
                        .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.assignment_outlined,
                          size: 56,
                          color: Color(0xFFAAB7B1),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Tidak ada laporan',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        Text('Coba ubah filter pencarian.'),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: list.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, i) => ReportCard(
                      report: list[i],
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ReportDetailScreen(report: list[i]),
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
