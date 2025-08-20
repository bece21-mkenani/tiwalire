import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';
import 'package:tiwalire/feature_setting/providers/settings_provider.dart';

class ProfileCard extends StatelessWidget {
  final Profile profile;
  final bool isActive;
  final Function()? onTap;
  final bool showDeleteButton;

  const ProfileCard({
    super.key,
    required this.profile,
    this.isActive = false,
    this.onTap,
    this.showDeleteButton = false,
  });

  void _deleteProfile(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const ImosysTextWidget(
          text: 'Delete Profile?',
          color: Colors.red,
          size: 20,
        ),
        content: ImosysTextWidget(
          text: 'Remove ${profile.name} permanently?',
          color: AppColors.deepGreen,
          size: 18,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const ImosysTextWidget(text: 'Cancel'),
          ),
          TextButton(
            onPressed: () {
              final settingsProvider = Provider.of<SettingsProvider>(
                context,
                listen: false,
              );
              settingsProvider.removeProfile(profile.name);
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: ImosysTextWidget(
                    text: '${profile.name} removed',
                    color: AppColors.white,
                    align: TextAlign.center,
                    size:18,
                  ),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const ImosysTextWidget(
              text: 'Yes',
              style: TextStyle(color: Colors.red),
            ),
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
      color: isActive ? Colors.orange[50] : null,
      child: ListTile(
        leading: CircleAvatar(
          radius: 30,
          backgroundImage: AssetImage(profile.avatarPath),
        ),
        title: ImosysTextWidget(
          text: profile.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isActive ? Colors.orange[800] : null,
          ),
        ),
        subtitle: ImosysTextWidget(
          text: '${profile.age} years | ${profile.grade}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showDeleteButton && !isActive)
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                onPressed: () => _deleteProfile(context),
              ),
            isActive
                ? const Icon(Icons.check_circle, color: Colors.green)
                : const Icon(Icons.arrow_forward_ios, size: 20),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
