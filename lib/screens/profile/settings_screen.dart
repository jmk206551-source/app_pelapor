import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Aplikasi',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Card(
            child: SwitchListTile(
              value: state.notificationsEnabled,
              onChanged: state.setNotifications,
              title: const Text('Notifikasi simulasi'),
              subtitle: const Text('Aktivitas laporan dan verifikasi'),
            ),
          ),
          const SizedBox(height: 16),
          const Card(
            child: ListTile(
              title: Text('Versi aplikasi'),
              subtitle: Text('1.0.0 — Prototype frontend'),
              trailing: Text('Dummy'),
            ),
          ),
        ],
      ),
    );
  }
}
