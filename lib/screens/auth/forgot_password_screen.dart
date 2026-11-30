import 'package:flutter/material.dart';

import '../../widgets/common.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final key = GlobalKey<FormState>();
  final email = TextEditingController();
  bool sent = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lupa password')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppLogo(),
                const SizedBox(height: 18),
                const Text(
                  'Atur ulang password',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                const Text('Masukkan email untuk simulasi tautan pemulihan.'),
                const SizedBox(height: 20),
                TextFormField(
                  controller: email,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: (v) => v == null || !v.contains('@')
                      ? 'Email tidak valid'
                      : null,
                ),
                const SizedBox(height: 12),
                if (sent)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF4EF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'Simulasi berhasil. Instruksi reset telah dikirim.',
                      style: TextStyle(color: Color(0xFF176B50)),
                    ),
                  ),
                const Spacer(),
                PrimaryButton(
                  label: 'Kirim tautan reset',
                  onPressed: () {
                    if (key.currentState!.validate()) {
                      setState(() => sent = true);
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
      ),
    );
  }
}
