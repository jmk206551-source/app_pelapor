import 'package:flutter/material.dart';

class CvResult {
  final String status;
  final String detectedType;
  final int confidence;
  final int relevance;
  final int duplicateRisk;
  const CvResult({
    required this.status,
    required this.detectedType,
    required this.confidence,
    required this.relevance,
    required this.duplicateRisk,
  });
}

class ReportModel {
  final String id;
  String title;
  String description;
  String category;
  String subcategory;
  String mainCategory;
  String severity;
  String location;
  String? photoAsset;
  String? resolutionNote;
  String address;
  String status;
  final DateTime date;
  final String reporter;
  final bool isMine;
  final String? photoPath;
  final String? afterPhotoPath;
  final List<int>? photoBytes;
  final CvResult cv;
  Map<String, int> reportVotes;
  Map<String, int> completionVotes;
  String reportVoteType;
  String completionVoteType;
  bool reportVotingOpen;
  bool completionVotingOpen;

  ReportModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.subcategory = '',
    this.mainCategory = 'Lainnya',
    required this.severity,
    required this.location,
    this.photoAsset,
    this.resolutionNote,
    required this.address,
    required this.status,
    required this.date,
    required this.reporter,
    required this.isMine,
    this.photoPath,
    this.afterPhotoPath,
    this.photoBytes,
    required this.cv,
    Map<String, int>? reportVotes,
    Map<String, int>? completionVotes,
    this.reportVoteType = '',
    this.completionVoteType = '',
    this.reportVotingOpen = true,
    this.completionVotingOpen = false,
  }) : reportVotes = reportVotes ?? {'sesuai': 0, 'tidak_sesuai': 0, 'ragu': 0},
       completionVotes =
           completionVotes ?? {'sesuai': 0, 'tidak_sesuai': 0, 'ragu': 0};

  static Color statusColor(String status) {
    if (status == 'Selesai') return const Color(0xFF2E7D32);
    if (status == 'Diproses') return const Color(0xFF1565C0);
    if (status == 'Memerlukan pemeriksaan') return const Color(0xFFE08A00);
    return const Color(0xFFB95A00);
  }
}
