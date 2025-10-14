import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/back_end/providers/user_provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';
import 'package:tiwalire/feature_setting/screens/profile_manager_screen.dart';
import 'package:tiwalire/utilities/reset_helper.dart';
import 'package:tiwalire/utilities/slide_left.dart';

class SettingsProvider with ChangeNotifier {
  bool _soundEnabled = true;
  String _language = 'English';

  bool get soundEnabled => _soundEnabled;
  String get language => _language;

  void toggleSound() {
    _soundEnabled = !_soundEnabled;
    notifyListeners();
  }

  void changeLanguage(String newLanguage) {
    _language = newLanguage;
    notifyListeners();
  }

  List<SettingItem> getSettings(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final activeUser = userProvider.activeUser;

    return [
      SettingItem(
        title: 'Manage Profiles',
        icon: Icons.people,
        onTap: () => _navigateToProfiles(context),
        color: Colors.blue,
      ),
      SettingItem(
        title: 'Change Language',
        icon: Icons.language,
        onTap: () => _showLanguageDialog(context),
        color: Colors.green,
      ),
      SettingItem(
        title: 'Sound Settings',
        icon: Icons.volume_up,
        onTap: toggleSound,
        color: Colors.orange,
      ),
      if (activeUser != null)
        SettingItem(
          title: 'Reset Progress',
          icon: Icons.restart_alt,
          onTap: () => _showResetDialog(context, activeUser),
          color: Colors.red,
        ),
    ];
  }

  void _navigateToProfiles(BuildContext context) {
    Navigator.push(context, SlideLeftRoute(page: ProfileManagerScreen()));
  }

  void _showResetDialog(BuildContext context, UserModel activeUser) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: ImosysTextWidget(
            text: 'Reset Progress?',
            size: 20,
            color: Colors.red,
          ),
          content: ImosysTextWidget(
            text:
                'Are you sure you want to reset all progress for ${activeUser.name}? This cannot be undone.',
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
                ProgressManager.resetCurrentUserProgress(context, activeUser);
                Navigator.pop(dialogContext);
              },
              child: ImosysTextWidget(text: 'Yes', size: 16, color: Colors.red),
            ),
          ],
        );
      },
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Select Language',
            style: GoogleFonts.roboto(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLanguageOption(context, 'English'),
              _buildLanguageOption(context, 'Chichewa'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption(BuildContext context, String lang) {
    return ListTile(
      title: Text(lang),
      trailing: _language == lang ? const Icon(Icons.check) : null,
      onTap: () {
        changeLanguage(lang);
        Navigator.pop(context);
      },
    );
  }
}
