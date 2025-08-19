import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/back_end/providers/app_data_provider.dart';
import 'package:tiwalire/constants/app_colors.dart';


class AppUtils {
  static void completeGame(BuildContext context) {
    final appDataProvider = Provider.of<AppDataProvider>(context, listen: false);
    appDataProvider.incrementDailyCompleted();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: ImosysTextWidget(
          text: 'Complete! 🎉',
          size: 24,
          color: AppColors.white,
          align: TextAlign.center,
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green,
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).size.height * 0.4,
          left: 30,
          right: 30,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}