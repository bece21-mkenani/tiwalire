import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/util/imosys_app_wrapper.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/constants/app_colors.dart';

class HeaderWidget extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String badgeText;
  final String titleText;
  final String emoji;


  const HeaderWidget({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.badgeText,
    required this.titleText,
    required this.emoji,

  });

  @override
  Widget build(BuildContext context) {
    final config = ImosysAppWrapper.of(context);

    return Center(
      child: Column(
        children: [
          SizedBox(height: config.defaultHorizontalMargin),
          // Badge Container
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: iconColor, size: 24),
                const SizedBox(width: 8),
                ImosysTextWidget(
                  text: badgeText,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: iconColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          // Title + Emoji
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                height: 1.1,
              ),
              children: [
                TextSpan(
                  text: "$titleText ",
                  style: TextStyle(color: AppColors.deepGreen,fontSize:38),
                ),
                TextSpan(
                  text: emoji,
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(fontSize: 38),
                    color: AppColors.deepGreen,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: config.defaultHorizontalMargin),
        ],
      ),
    );
  }
}
