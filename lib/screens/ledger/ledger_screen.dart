import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/app_state.dart';

class LedgerScreen extends StatelessWidget {
  final String? reportId;
  const LedgerScreen({super.key, this.reportId});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final ledger = reportId == null
        ? state.ledger
        : state.ledger.where((l) => l.reportId == reportId).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Ledger transparansi')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF3EF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Catatan berikut adalah ledger simulasi lokal. Tidak ada data yang disimpan di blockchain nyata.',
              style: TextStyle(fontSize: 13, color: Color(0xFF176B50)),
            ),
          ),
          const SizedBox(height: 12),
          if (ledger.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: Text('Belum ada aktivitas tercatat.')),
              ),
            )
          else
            ...ledger.map(
              (l) => Card(
                child: ListTile(
                  title: Text(l.type),
                  subtitle: Text(
                    '${l.reportId}\n${l.activityId} • ${l.time.day}/${l.time.month}/${l.time.year} ${l.time.hour}:${l.time.minute.toString().padLeft(2, '0')}',
                  ),
                  isThreeLine: true,
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(l.status, style: const TextStyle(fontSize: 11)),
                      Text(
                        l.hash,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF78877F),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
