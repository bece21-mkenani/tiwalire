import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:tiwalire/constants/app_colors.dart';

class PdfViewerScreen extends StatelessWidget {
  final String pdfPath;
  final String title;

  const PdfViewerScreen({
    super.key,
    required this.pdfPath,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: ImosysTextWidget(text: title, color: AppColors.white, size: 24),
        backgroundColor: AppColors.tertiary,
      ),
      body: SfPdfViewer.asset(pdfPath),
    );
  }
}
