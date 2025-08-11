import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/constants/app_colors.dart';
import '../models/learning_category.dart';

class LearningCard extends StatefulWidget {
  final  LearningCategory category;
  final VoidCallback? onTap;

  const LearningCard({super.key, required this.category, this.onTap});

  @override
  // ignore: library_private_types_in_public_api
  _LearningCardState createState() => _LearningCardState();
}

class _LearningCardState extends State<LearningCard>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: widget.category.color.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            // Progress indicator
            if (widget.category.progress > 0)
              Container(
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.muted,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: widget.category.progress / 100,
                  child: Container(
                    decoration: BoxDecoration(
                      color: widget.category.color,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                  ),
                ),
              ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Icon
                      Container(
                        width: 240,
                        height: 150,
                        decoration: BoxDecoration(
                          color: widget.category.lightColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              // ignore: deprecated_member_use
                              color: widget.category.color
                                  // ignore: deprecated_member_use
                                  .withOpacity(0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            widget.category.iconPath,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Title
                      ImosysTextWidget(
                        text: widget.category.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                        align: TextAlign.center,
                      ),

                      const SizedBox(height: 8),

                      // Description
                      ImosysTextWidget(
                        text: widget.category.description,
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                        align: TextAlign.center,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 24),

                      // Action Button
                      Container(
                        width: double.infinity,
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              widget.category.color,
                              // ignore: deprecated_member_use
                              widget.category.color.withOpacity(0.8),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              // ignore: deprecated_member_use
                              color: widget.category.color.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: widget.onTap,
                            child: const Center(
                              child: ImosysTextWidget(
                                text: 'Continue Learning',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Progress text
                      if (widget.category.progress > 0) ...[
                        const SizedBox(height: 12),
                        ImosysTextWidget(
                          text: '${widget.category.progress.toInt()}% Complete',
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 14,
                              color: AppColors.textSecondary,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
