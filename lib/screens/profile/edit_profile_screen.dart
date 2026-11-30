import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/app_state.dart';
import '../../widgets/common.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final key = GlobalKey<FormState>();
  late final name = TextEditingController(
    text: context.read<AppState>().user.name,
  );
  late final email = TextEditingController(
    text: context.read<AppState>().user.email,
  );
  late final phone = TextEditingController(
    text: context.read<AppState>().user.phone,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit profil')),
      body: SafeArea(
        child: Form(
          key: key,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Center(
                child: Stack(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: Color(0xFFE2ECE7),
                      child: Icon(
                        Icons.person,
                        size: 50,
                        color: Color(0xFF176B50),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 17,
                        backgroundColor: const Color(0xFF176B50),
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () => ScaffoldMessenger.of(context)
                              .showSnackBar(
                                const SnackBar(
                                  content: Text('Avatar dummy dipilih'),
                                ),
                              ),
                          icon: const Icon(
                            Icons.camera_alt,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (v) =>
                    v == null || v.length < 3 ? 'Nama tidak valid' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: email,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v) =>
                    v == null || !v.contains('@') ? 'Email tidak valid' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Nomor telepon'),
                validator: (v) =>
                    v == null || v.length < 10 ? 'Nomor tidak valid' : null,
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                label: 'Simpan perubahan',
                icon: Icons.save_outlined,
                onPressed: () {
                  if (key.currentState!.validate()) {
                    context.read<AppState>().updateUser(
                      name: name.text,
                      email: email.text,
                      phone: phone.text,
                    );
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Profil berhasil diperbarui'),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
