import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:tiwalire/back_end/widgets/header_widget.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/constants/strings.dart';
import 'package:tiwalire/feature_study/data/study_materials_data.dart';
import 'package:tiwalire/feature_study/models/study_material.dart';
import 'package:tiwalire/feature_study/screens/pdf_viewer_screen.dart';

class StudyScreen extends StatelessWidget {
  const StudyScreen({super.key});

  void _openPdf(BuildContext context, StudyMaterial material) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.orange[800],
        content: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(width: 10),
            ImosysTextWidget(
              text: "Opening: ${material.title}",
              size: 20,
              color: AppColors.white,
            ),
          ],
        ),
      ),
    );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            PdfViewerScreen(pdfPath: material.assetPath, title: material.title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final materials = StudyMaterialsData.materials;
    final config = ImosysAppWrapper.of(context);

    return Scaffold(
      backgroundColor: AppColors.scafordbgcolor,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: ImosysTextWidget(
          text: "Study Time 📚",
          size: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.white,
        ),
        backgroundColor: AppColors.tertiary,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            HeaderWidget(
              icon: Icons.bookmark_add,
              badgeText: Strings.readyTostudy,
              emoji: "📖",
              iconColor: AppColors.primary,
              titleText: Strings.studyText,
            ),
            SizedBox(height: config.defaultHorizontalMargin),
            Expanded(
              child: GridView.builder(
                itemCount: materials.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.67,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 20,
                ),
                itemBuilder: (context, index) {
                  final material = materials[index];
                  return GestureDetector(
                    onTap: () => _openPdf(context, material),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 8),
                          SizedBox(
                            width: 100,
                            height: 70,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(18),
                              ),
                              child: Image.asset(
                                material.image,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              children: [
                                Text(
                                  material.title,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.lato(
                                    fontSize: 18,
                                    color: AppColors.tertiary,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  material.description,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.lato(
                                    fontSize: 14,
                                    
                                    
                                    
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.tertiary,
                              borderRadius: const BorderRadius.vertical(
                                bottom: Radius.circular(18),
                              ),
                            ),
                            child: InkWell(
                              onTap: () => _openPdf(context, material),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 8,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(
                                      Icons.picture_as_pdf,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      "Open PDF",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
