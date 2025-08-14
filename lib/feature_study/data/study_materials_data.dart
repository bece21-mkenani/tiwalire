import 'package:tiwalire/constants/app_images.dart';
import 'package:tiwalire/feature_study/models/study_material.dart';

class StudyMaterialsData {
  static final List<StudyMaterial> materials = [
    StudyMaterial(
      title: "Alphabet Fun",
      description: "Learn your ABCs with colorful pictures!",
      assetPath: "assets/pdfs/alphabet.pdf",
      image: AppImages.alpImage,
    ),
    StudyMaterial(
      title: "Counting Numbers",
      description: "Count from 1 to 100 with fun activities.",
      assetPath: "assets/pdfs/numbers.pdf",
      image: AppImages.numImage,
    ),
    StudyMaterial(
      title: "Shapes",
      description: "Identify and explore shapes.",
      assetPath: "assets/pdfs/shape_colors.pdf",
      image: AppImages.shap,
    ),
     StudyMaterial(
      title: "Colors",
      description: "Identify and explore colors.",
      assetPath: "assets/pdfs/Colors.pdf",
      image: AppImages.color,
    ),
  ];
}
