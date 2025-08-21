import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/back_end/providers/app_data_provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/constants/app_images.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';
import 'package:tiwalire/feature_setting/screens/profile_manager_screen.dart';
import 'package:tiwalire/utilities/reset_helper.dart';

class SettingsProvider with ChangeNotifier {
  bool _soundEnabled = true;
  String _language = 'English';
  Profile _currentProfile;
  final Box<Profile> _profilesBox = Hive.box<Profile>('profiles_box');
  SettingsProvider()
    : _currentProfile = Profile(
        name: 'Mphatso',
        avatarPath: AppImages.avatar1,
        age: 8,
        grade: 'Grade 3',
      )
  {
    _initializeProfiles();
  }

  bool get soundEnabled => _soundEnabled;
  String get language => _language;
  Profile get currentProfile => _currentProfile;
  List<Profile> get profiles => _profilesBox.values.toList();

  void _initializeProfiles() {
    if (_profilesBox.isEmpty) {
      _profilesBox.put('Mphatso', _currentProfile);
    } else {
      _currentProfile = _profilesBox.values.first;
    }
  }

  void toggleSound() {
    _soundEnabled = !_soundEnabled;
    notifyListeners();
  }

  void changeLanguage(String newLanguage) {
    _language = newLanguage;
    notifyListeners();
  }

  void updateProfile(Profile newProfile) {
    _currentProfile = newProfile;
    notifyListeners();
  }

  Future<void> addProfile(Profile profile) async {
    await _profilesBox.put(profile.name, profile);
    notifyListeners();
  }

  Future<void> removeProfile(String profileName) async {
    await _profilesBox.delete(profileName);
    notifyListeners();
  }

  List<SettingItem> getSettings(BuildContext context) {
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
      SettingItem(
        title: 'Reset Progress',
        icon: Icons.restart_alt,
        onTap: () => _showResetDialog(context),
        color: Colors.red,
      ),
    ];
  }

  void _navigateToProfiles(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProfileManagerScreen()),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: ImosysTextWidget(
            text: 'Select Language',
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

  void _showResetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: ImosysTextWidget(
            text: 'Reset Progress?',
            style: GoogleFonts.roboto(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          content: const ImosysTextWidget(
            text:
                'Are you sure you want to reset all progress? This cannot be undone.',
            color: AppColors.deepGreen,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const ImosysTextWidget(text: 'Cancel'),
            ),
            TextButton(
              onPressed: () {
                final appDataProvider = Provider.of<AppDataProvider>(
                  context,
                  listen: false,
                );
                // resstting progress
                appDataProvider.resetDailyProgress();
                ProgressManager.resetAllProgress(context);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    duration: const Duration(seconds: 2),
                    backgroundColor: Colors.green,
                    content: ImosysTextWidget(
                      text: 'Progress reset successfully!',
                      align: TextAlign.center,
                      style: GoogleFonts.lato(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
              child: const ImosysTextWidget(
                text: 'Yes',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}
