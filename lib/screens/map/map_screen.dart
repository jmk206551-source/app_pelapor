import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/report_categories.dart';
import '../../models/report_model.dart';
import '../../state/app_state.dart';
import '../reports/report_detail_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});
  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  String status = 'Semua';
  String category = 'Semua';
  ReportModel? selected;

  @override
  Widget build(BuildContext context) {
    final all = context.watch<AppState>().reports;
    final list = all
        .where(
          (r) =>
              (status == 'Semua' || r.status == status) &&
              (category == 'Semua' || r.mainCategory == category),
        )
        .toList();
    selected ??= list.isNotEmpty ? list.first : null;
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: status,
                    decoration: const InputDecoration(
                      labelText: 'Status',
                      isDense: true,
                    ),
                    items: ['Semua', 'Menunggu', 'Diproses', 'Selesai']
                        .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                        .toList(),
                    onChanged: (v) => setState(() => status = v!),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: const InputDecoration(
                      labelText: 'Kategori',
                      isDense: true,
                    ),
                    items: ReportCategories.list
                        .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                        .toList(),
                    onChanged: (v) => setState(() => category = v!),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                Container(
                  margin: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF0E9),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFCEDBD5)),
                  ),
                  child: CustomPaint(
                    size: Size.infinite,
                    painter: _MapPainter(),
                  ),
                ),
                for (int i = 0; i < list.length; i++)
                  Positioned(
                    left: 35 + (i * 72) % 250,
                    top: 55 + (i * 89) % 300,
                    child: GestureDetector(
                      onTap: () => setState(() => selected = list[i]),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: ReportModel.statusColor(list[i].status),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: const [
                            BoxShadow(color: Colors.black26, blurRadius: 6),
                          ],
                        ),
                        child: Icon(
                          ReportCategories.iconFor(list[i].mainCategory),
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  right: 20,
                  top: 24,
                  child: FloatingActionButton.small(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Lokasi pengguna simulasi dipusatkan'),
                      ),
                    ),
                    child: const Icon(Icons.my_location),
                  ),
                ),
                if (selected != null)
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 20,
                    child: Card(
                      child: ListTile(
                        title: Text(
                          selected!.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          '${selected!.location} • ${selected!.status}',
                        ),
                        trailing: FilledButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ReportDetailScreen(report: selected!),
                            ),
                          ),
                          child: const Text('Detail'),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final road = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 18;
    final path = Path()
      ..moveTo(0, size.height * .25)
      ..quadraticBezierTo(
        size.width * .5,
        size.height * .1,
        size.width,
        size.height * .55,
      )
      ..moveTo(size.width * .2, size.height)
      ..quadraticBezierTo(
        size.width * .5,
        size.height * .45,
        size.width * .75,
        0,
      );
    canvas.drawPath(path, road);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
