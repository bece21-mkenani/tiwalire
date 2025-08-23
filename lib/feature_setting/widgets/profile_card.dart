import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/back_end/providers/user_provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';

class ProfileCard extends StatelessWidget {
  final UserModel user;
  final bool isActive;
  final Function()? onTap;

  const ProfileCard({
    super.key,
    required this.user,
    this.isActive = false,
    this.onTap,
  });

  void _deleteProfile(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const ImosysTextWidget(
          text: 'Delete Profile?',
          color: Colors.red,
          size: 20,
        ),
        content: ImosysTextWidget(
          text: 'Remove ${user.name} permanently?',
          style: TextStyle(
            fontSize: 16,
            fontStyle: FontStyle.italic,
            color: AppColors.deepGreen,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: ImosysTextWidget(
              text: 'Cancel',
              size: 16,
              color: AppColors.black,
            ),
          ),
          TextButton(
            onPressed: () {
              Provider.of<UserProvider>(
                context,
                listen: false,
              ).deleteUser(user);
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: ImosysTextWidget(
                    text: '${user.name} removed',
                    color: AppColors.white,
                    align: TextAlign.center,
                    size: 18,
                  ),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: ImosysTextWidget(text: 'Yes', size: 16, color: Colors.red),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: isActive ? AppColors.background : Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          radius: 30,
          backgroundImage: AssetImage(user.avatarPath),
        ),
        title: ImosysTextWidget(
          text: user.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isActive ? AppColors.deepGreen : Colors.black,
            fontSize: 18,
          ),
        ),
        subtitle: ImosysTextWidget(
          text: '${user.age} years | ${user.grade}',
          color: isActive ? AppColors.accent : AppColors.animals,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isActive)
              const Icon(
                Icons.check_circle,
                color: AppColors.deepGreen,
                size: 24,
              )
            else
              const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 20),
            if (!isActive)
              IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () => _deleteProfile(context),
              ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
