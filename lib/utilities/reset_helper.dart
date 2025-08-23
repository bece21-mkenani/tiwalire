import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';

class ProgressManager {
  static void resetCurrentUserProgress(
    BuildContext context,
    UserModel activeUser,
  ) {
    final box = Hive.box('progressBox');

    box.delete(activeUser.id);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: ImosysTextWidget(
          text: 'Progress for ${activeUser.name} has been reset!',
          size: 18,
          align: TextAlign.center,
          color: AppColors.white,
        ),
        backgroundColor: Colors.green,
      ),
    );
  }
}
