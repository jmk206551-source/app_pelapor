import 'package:flutter/material.dart';

class ReportCategories {
  static const Map<String, List<String>> groups = {
    'Infrastruktur dan Jalan': [
      'Jalan berlubang',
      'Jalan retak',
      'Jalan amblas',
      'Kerusakan permukaan jalan',
      'Trotoar rusak',
      'Jembatan rusak',
      'Drainase dan saluran air',
      'Lampu jalan rusak',
      'Rambu lalu lintas rusak',
      'Marka jalan',
    ],
    'Lingkungan dan Kebersihan': [
      'Sampah menumpuk',
      'Pembuangan sampah ilegal',
      'Banjir',
      'Genangan air',
      'Pencemaran lingkungan',
      'Pohon tumbang',
      'Pohon berbahaya',
      'Gangguan lingkungan lainnya',
    ],
    'Fasilitas Umum': [
      'Fasilitas taman rusak',
      'Fasilitas olahraga rusak',
      'Fasilitas taman bermain rusak',
      'Fasilitas umum rusak',
      'Toilet umum',
      'Halte',
      'Bangunan fasilitas umum',
    ],
    'Pelayanan Publik': [
      'Permasalahan pelayanan administrasi',
      'Permasalahan fasilitas pelayanan publik',
      'Pelayanan kesehatan',
      'Pelayanan pendidikan',
      'Pelayanan administrasi kependudukan',
      'Permasalahan fasilitas sekolah',
      'Permasalahan fasilitas puskesmas',
    ],
    'Keamanan dan Ketertiban': [
      'Gangguan ketertiban lingkungan',
      'Fasilitas keselamatan rusak',
      'Kondisi berbahaya di lingkungan publik',
      'Gangguan keamanan lingkungan',
    ],
    'Air dan Utilitas': [
      'Kebocoran pipa air',
      'Gangguan pasokan air',
      'Gangguan listrik fasilitas umum',
      'Permasalahan utilitas publik lainnya',
    ],
    'Lainnya': ['Permasalahan daerah lainnya'],
  };

  static String mainFor(String subcategory) {
    for (final entry in groups.entries) {
      if (entry.value.contains(subcategory)) return entry.key;
    }
    return 'Lainnya';
  }

  static IconData iconFor(String main) {
    switch (main) {
      case 'Infrastruktur dan Jalan':
        return Icons.add_road_rounded;
      case 'Lingkungan dan Kebersihan':
        return Icons.eco_outlined;
      case 'Fasilitas Umum':
        return Icons.apartment_outlined;
      case 'Pelayanan Publik':
        return Icons.badge_outlined;
      case 'Keamanan dan Ketertiban':
        return Icons.shield_outlined;
      case 'Air dan Utilitas':
        return Icons.water_drop_outlined;
      default:
        return Icons.report_outlined;
    }
  }

  static String imageFor(String subcategory) {
    if (subcategory.contains('lubang') ||
        subcategory.contains('retak') ||
        subcategory.contains('amblas') ||
        subcategory.contains('permukaan')) {
      return 'assets/reports/road.png';
    }
    if (subcategory.contains('Lampu')) {
      return 'assets/reports/streetlight.png';
    }
    if (subcategory.contains('Sampah')) {
      return 'assets/reports/waste.png';
    }
    if (subcategory.contains('Drainase') ||
        subcategory.contains('Genangan') ||
        subcategory.contains('Banjir')) {
      return 'assets/reports/drainage.png';
    }
    if (subcategory.contains('Pohon')) {
      return 'assets/reports/tree.png';
    }
    if (subcategory.contains('taman') || subcategory.contains('lapangan')) {
      return 'assets/reports/park.png';
    }
    if (subcategory.contains('pelayanan') ||
        subcategory.contains('administrasi') ||
        subcategory.contains('pendidikan') ||
        subcategory.contains('kesehatan') ||
        subcategory.contains('Puskesmas') ||
        subcategory.contains('Sekolah')) {
      return 'assets/reports/public_service.png';
    }
    if (subcategory.contains('air') || subcategory.contains('Pipa')) {
      return 'assets/reports/water.png';
    }
    if (subcategory.contains('listrik') || subcategory.contains('utilitas')) {
      return 'assets/reports/utilities.png';
    }
    if (subcategory.contains('keamanan') ||
        subcategory.contains('berbahaya') ||
        subcategory.contains('ketertiban')) {
      return 'assets/reports/safety.png';
    }
    return 'assets/reports/general.png';
  }

  static List<String> get list => ['Semua', ...groups.keys];
}
