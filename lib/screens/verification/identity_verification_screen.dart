import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/app_state.dart';
import '../../widgets/common.dart';

class IdentityVerificationScreen extends StatefulWidget {
  const IdentityVerificationScreen({super.key});
  @override
  State<IdentityVerificationScreen> createState() =>
      _IdentityVerificationScreenState();
}

class _IdentityVerificationScreenState
    extends State<IdentityVerificationScreen> {
  final key = GlobalKey<FormState>();
  final name = TextEditingController();
  final nik = TextEditingController();
  bool agree = false,
      id = false,
      selfie = false,
      processing = false,
      done = false;

  void verify() {
    if (!key.currentState!.validate() || !agree || !id || !selfie) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lengkapi data dan dua bukti simulasi')),
      );
      return;
    }
    setState(() => processing = true);
    Future.delayed(const Duration(milliseconds: 700), () {
      if (mounted) {
        context.read<AppState>().verifyIdentity();
        setState(() {
          processing = false;
          done = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final verified = context.watch<AppState>().user.verified;
    return Scaffold(
      appBar: AppBar(title: const Text('Verifikasi identitas')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    verified ? Icons.verified : Icons.shield_outlined,
                    color: verified
                        ? const Color(0xFF176B50)
                        : const Color(0xFFB95A00),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          verified
                              ? 'Identitas terverifikasi (simulasi)'
                              : 'Status identitas belum terverifikasi',
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Verifikasi diperlukan untuk memberikan voting komunitas.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF68766F),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF7E8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Gunakan data dummy. Halaman ini tidak terhubung ke Dukcapil atau layanan eksternal.',
              style: TextStyle(fontSize: 13),
            ),
          ),
          const SizedBox(height: 16),
          Form(
            key: key,
            child: Column(
              children: [
                TextFormField(
                  controller: name,
                  decoration: const InputDecoration(
                    labelText: 'Nama sesuai identitas dummy',
                  ),
                  validator: (v) =>
                      v == null || v.length < 3 ? 'Nama tidak valid' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: nik,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'NIK dummy'),
                  validator: (v) => v == null || v.length != 16
                      ? 'Masukkan 16 angka dummy'
                      : null,
                ),
                const SizedBox(height: 12),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: Color(0xFFDBE5E0)),
                  ),
                  leading: Icon(
                    id ? Icons.check_circle : Icons.badge_outlined,
                    color: id ? const Color(0xFF176B50) : null,
                  ),
                  title: const Text('Foto identitas simulasi'),
                  trailing: TextButton(
                    onPressed: () => setState(() => id = true),
                    child: Text(id ? 'Dipilih' : 'Unggah'),
                  ),
                ),
                const SizedBox(height: 8),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: Color(0xFFDBE5E0)),
                  ),
                  leading: Icon(
                    selfie ? Icons.check_circle : Icons.face_retouching_natural,
                    color: selfie ? const Color(0xFF176B50) : null,
                  ),
                  title: const Text('Selfie simulasi'),
                  trailing: TextButton(
                    onPressed: () => setState(() => selfie = true),
                    child: Text(selfie ? 'Dipilih' : 'Unggah'),
                  ),
                ),
                CheckboxListTile(
                  value: agree,
                  onChanged: (v) => setState(() => agree = v ?? false),
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Saya menyetujui simulasi verifikasi identitas.',
                  ),
                ),
                const SizedBox(height: 10),
                PrimaryButton(
                  label: processing
                      ? 'Memproses...'
                      : 'Mulai verifikasi simulasi',
                  icon: Icons.verified_user,
                  onPressed: processing ? null : verify,
                ),
                if (done)
                  const Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Card(
                      child: ListTile(
                        leading: Icon(
                          Icons.check_circle,
                          color: Color(0xFF176B50),
                        ),
                        title: Text('Verifikasi berhasil'),
                        subtitle: Text(
                          'Anda sekarang memiliki hak voting dalam simulasi.',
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
