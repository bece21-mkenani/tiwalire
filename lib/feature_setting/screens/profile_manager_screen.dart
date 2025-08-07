import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:imosys_flutter_package/widgets/imosys_button.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';
import 'package:tiwalire/feature_setting/providers/settings_provider.dart';
import 'package:tiwalire/feature_setting/widgets/profile_card.dart';

class ProfileManagerScreen extends StatelessWidget {
  ProfileManagerScreen({super.key});

  final List<Profile> profiles = [
    Profile(
      name: 'Kenani',
      avatarPath: 'assets/avatars/avatar1.jpg',
      age: 8,
      grade: 'Grade 3',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    final config = ImosysAppWrapper.of(context);
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        backgroundColor: Colors.orange[800],
        title: const ImosysTextWidget(
          text: 'Manage Profiles',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.offWhite, Color(0xFFFFECB3)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Current Profile Header
              Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const ImosysTextWidget(
                      text: 'Current Profile',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ProfileCard(
                      profile: settingsProvider.currentProfile,
                      isActive: true,
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              // Divider
              const Divider(height: 20, thickness: 2),

              // Other Profiles
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    const ImosysTextWidget(
                      text: 'Switch Profile',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...profiles
                        .where(
                          (p) => p.name != settingsProvider.currentProfile.name,
                        )
                        .map((profile) {
                          return ProfileCard(
                            profile: profile,
                            onTap: () =>
                                settingsProvider.updateProfile(profile),
                          );
                        }),

                    // Add Profile Button
                    const SizedBox(height: 20),
                    Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ListTile(
                        leading: const Icon(Icons.add, color: Colors.green),
                        title: ImosysTextWidget(
                          text: 'Add New Profile',
                          style: GoogleFonts.lato(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        onTap: () => _showAddProfileDialog(context, config),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddProfileDialog(BuildContext context, ImosysConfig config) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: ImosysTextWidget(
            text: 'Add New Profile',
            style: GoogleFonts.lato(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ImosysTextField(
                hint: 'Enter Name',
                hintFontColor: Colors.grey,
                controller: TextEditingController(),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: config.defaultVerticalMargin),
              ImosysTextField(
                hint: 'Enter Age',
                hintFontColor: Colors.grey,
                controller: TextEditingController(),
                keyboardType: TextInputType.number,
              ),
             SizedBox(height: config.defaultVerticalMargin),
              ImosysTextField(
                hint: 'Enter Grade',
                hintFontColor: Colors.grey,
                controller: TextEditingController(),
                keyboardType: TextInputType.text,
              ),
            ],
          ),
          actions: [
            ImosysButton(
              onTap: () => Navigator.pop(context),
              text: "Cancel",
              color: Colors.transparent,
            ),
            TextButton(
              onPressed: () {
                // Add profile logic
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    duration: Duration(seconds: 2),
                    backgroundColor: Colors.green,
                    content: ImosysTextWidget(
                      text: 'Profile added!',
                      align: TextAlign.center,
                      style: GoogleFonts.lato(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
              child: const ImosysTextWidget(text: 'Add'),
            ),
          ],
        );
      },
    );
  }
}
