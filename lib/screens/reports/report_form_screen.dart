import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../core/constants/report_categories.dart';
import '../../models/report_model.dart';
import '../../state/app_state.dart';
import '../../widgets/common.dart';
import '../../widgets/report_photo.dart';
import 'report_analysis_screen.dart';

class ReportFormScreen extends StatefulWidget {
  const ReportFormScreen({super.key});
  @override
  State<ReportFormScreen> createState() => _ReportFormScreenState();
}

class _ReportFormScreenState extends State<ReportFormScreen> {
  final formKey = GlobalKey<FormState>();
  final title = TextEditingController();
  final description = TextEditingController();
  final address = TextEditingController();
  String mainCategory = 'Infrastruktur dan Jalan';
  String subcategory = 'Jalan berlubang';
  String urgency = 'Sedang';
  String location = 'Jl. Sudirman';
  String? photo;
  Uint8List? photoBytes;

  Future<void> pickPhoto() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 78,
    );
    if (picked != null) {
      setState(() {
        photo = picked.path;
        photoBytes = null; // Reset photoBytes when a new photo is picked
      });

      // Read the bytes of the selected image file
      final bytes = await picked.readAsBytes();
      setState(() {
        photoBytes = bytes;
      });
    }
  }

  void submit() {
    if (!formKey.currentState!.validate()) return;
    if (photo == null && photoBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih foto bukti laporan terlebih dahulu'),
        ),
      );
      return;
    }

    final report = ReportModel(
      id: 'LPJ-2026-${1040 + context.read<AppState>().reports.length}',
      title: title.text.trim(),
      description: description.text.trim(),
      category: subcategory,
      subcategory: subcategory,
      mainCategory: mainCategory,
      severity: urgency,
      location: location,
      address: address.text.trim(),
      status: 'Menunggu',
      date: DateTime.now(),
      reporter: context.read<AppState>().user.name,
      isMine: true,
      photoPath: photo,
      cv: CvResult(
        status: 'Valid',
        detectedType: 'Relevansi foto $subcategory',
        confidence: 87,
        relevance: 92,
        duplicateRisk: 14,
      ),
      reportVotes: {'sesuai': 0, 'tidak_sesuai': 0, 'ragu': 0},
      completionVotes: {'sesuai': 0, 'tidak_sesuai': 0, 'ragu': 0},
      photoBytes: photoBytes,
    );

    context.read<AppState>().addReport(report);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => ReportAnalysisScreen(report: report)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subcategories = ReportCategories.groups[mainCategory] ?? const [];
    if (!subcategories.contains(subcategory)) subcategory = subcategories.first;

    return Scaffold(
      appBar: AppBar(title: const Text('Buat laporan')),
      body: SafeArea(
        child: Form(
          key: formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Foto bukti',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Container(
                height: 180,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F4F2),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFDBE5E0)),
                ),
                child: photo == null
                    ? InkWell(
                        onTap: pickPhoto,
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_a_photo_outlined,
                              size: 38,
                              color: Color(0xFF176B50),
                            ),
                            SizedBox(height: 8),
                            Text('Pilih foto dari galeri'),
                          ],
                        ),
                      )
                    : Stack(
                        fit: StackFit.expand,
                        children: [
                          ReportPhoto(
                            photoPath: photo,
                            photoBytes: photoBytes,
                            height: 180,
                            width: double.infinity,
                          ),
                          Positioned(
                            right: 8,
                            bottom: 8,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                FilledButton.icon(
                                  onPressed: pickPhoto,
                                  icon: const Icon(Icons.swap_horiz),
                                  label: const Text('Ganti'),
                                ),
                                const SizedBox(width: 6),
                                FilledButton.icon(
                                  onPressed: () => setState(() {
                                    photo = null;
                                    photoBytes = null;
                                  }),
                                  icon: const Icon(Icons.delete_outline),
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFFB94A48),
                                  ),
                                  label: const Text('Hapus'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: mainCategory,
                decoration: const InputDecoration(labelText: 'Kategori utama'),
                items: ReportCategories.groups.keys
                    .map(
                      (value) =>
                          DropdownMenuItem(value: value, child: Text(value)),
                    )
                    .toList(),
                onChanged: (value) => setState(() {
                  mainCategory = value!;
                  subcategory = ReportCategories.groups[mainCategory]!.first;
                }),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: subcategories.first,
                key: ValueKey(mainCategory),
                decoration: const InputDecoration(labelText: 'Subkategori'),
                items: subcategories
                    .map(
                      (value) =>
                          DropdownMenuItem(value: value, child: Text(value)),
                    )
                    .toList(),
                onChanged: (value) => setState(() => subcategory = value!),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: title,
                decoration: const InputDecoration(labelText: 'Judul laporan'),
                validator: (value) => value == null || value.trim().length < 5
                    ? 'Judul minimal 5 karakter'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: description,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi permasalahan',
                  alignLabelWithHint: true,
                ),
                validator: (value) => value == null || value.trim().length < 10
                    ? 'Deskripsi minimal 10 karakter'
                    : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: urgency,
                decoration: const InputDecoration(labelText: 'Tingkat urgensi'),
                items: ['Ringan', 'Sedang', 'Berat', 'Darurat']
                    .map(
                      (value) =>
                          DropdownMenuItem(value: value, child: Text(value)),
                    )
                    .toList(),
                onChanged: (value) => setState(() => urgency = value!),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: location,
                decoration: const InputDecoration(labelText: 'Lokasi simulasi'),
                items:
                    [
                          'Jl. Sudirman',
                          'Jl. Merdeka',
                          'Jl. Raya Utara',
                          'Jl. Veteran',
                          'Jl. Ahmad Yani',
                          'Pasar Baru',
                          'Taman Melati',
                          'Kantor Kecamatan',
                          'Jl. Cempaka',
                        ]
                        .map(
                          (value) => DropdownMenuItem(
                            value: value,
                            child: Text(value),
                          ),
                        )
                        .toList(),
                onChanged: (value) => setState(() => location = value!),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: address,
                decoration: const InputDecoration(
                  labelText: 'Alamat lengkap',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
                validator: (value) => value == null || value.trim().length < 5
                    ? 'Alamat tidak boleh kosong'
                    : null,
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                label: 'Pratinjau & kirim laporan',
                icon: Icons.send,
                onPressed: submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
