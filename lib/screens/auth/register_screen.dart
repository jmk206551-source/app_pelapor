import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_model.dart';
import '../../state/app_state.dart';
import '../../widgets/common.dart';
import '../main/main_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final key = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final pass = TextEditingController();
  final confirm = TextEditingController();
  bool agree = false;
  bool show = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar akun')),
      body: SafeArea(
        child: Form(
          key: key,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Buat akun pengguna biasa',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              const Text(
                'Data hanya digunakan dalam simulasi lokal.',
                style: TextStyle(color: Color(0xFF728079)),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: name,
                decoration: const InputDecoration(
                  labelText: 'Nama lengkap',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (v) => v == null || v.length < 3
                    ? 'Nama tidak boleh kosong'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                validator: (v) =>
                    v == null || !v.contains('@') ? 'Email tidak valid' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Nomor telepon',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
                validator: (v) =>
                    v == null || v.length < 10 ? 'Nomor tidak valid' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: pass,
                obscureText: !show,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => show = !show),
                    icon: Icon(show ? Icons.visibility_off : Icons.visibility),
                  ),
                ),
                validator: (v) =>
                    v == null || v.length < 6 ? 'Minimal 6 karakter' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: confirm,
                obscureText: !show,
                decoration: const InputDecoration(
                  labelText: 'Konfirmasi password',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
                validator: (v) => v != pass.text ? 'Password tidak sama' : null,
              ),
              CheckboxListTile(
                value: agree,
                onChanged: (v) => setState(() => agree = v ?? false),
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Saya menyetujui penggunaan data dummy untuk prototype ini.',
                ),
              ),
              const SizedBox(height: 8),
              PrimaryButton(
                label: 'Daftar',
                icon: Icons.person_add,
                onPressed: !agree
                    ? null
                    : () {
                        if (key.currentState!.validate()) {
                          context.read<AppState>().register(
                            AppUser(
                              name: name.text,
                              email: email.text,
                              phone: phone.text,
                            ),
                          );
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MainScreen(),
                            ),
                            (_) => false,
                          );
                        }
                      },
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Kembali ke login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
