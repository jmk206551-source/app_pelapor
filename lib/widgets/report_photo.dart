import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../core/constants/report_categories.dart';
import '../models/report_model.dart';

class ReportPhoto extends StatelessWidget {
  final ReportModel? report;
  final String? photoPath;
  final Uint8List? photoBytes;
  final String? assetPath;
  final double height;
  final double? width;
  final BoxFit fit;
  final VoidCallback? onTap;
  final VoidCallback? onReplace;
  final VoidCallback? onRemove;

  const ReportPhoto({
    super.key,
    this.report,
    this.photoPath,
    this.photoBytes,
    this.assetPath,
    this.height = 220,
    this.width,
    this.fit = BoxFit.cover,
    this.onTap,
    this.onReplace,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final bytes =
        photoBytes ??
        (report?.photoBytes != null
            ? Uint8List.fromList(report!.photoBytes!)
            : null);
    final path = photoPath ?? report?.photoPath;

    if (bytes != null) {
      return GestureDetector(
        onTap: onTap,
        child: Image.memory(bytes, height: height, width: width, fit: fit),
      );
    }

    if (!kIsWeb && path != null) {
      return GestureDetector(
        onTap: onTap,
        child: Image.file(File(path), height: height, width: width, fit: fit),
      );
    }

    final fallback =
        assetPath ??
        (report != null
            ? ReportCategories.imageFor(
                report!.subcategory.isNotEmpty
                    ? report!.subcategory
                    : report!.category,
              )
            : 'assets/reports/general.png');

    return GestureDetector(
      onTap: onTap,
      child: Image.asset(fallback, height: height, width: width, fit: fit),
    );
  }
}
