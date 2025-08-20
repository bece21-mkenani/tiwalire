import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:imosys_flutter_package/widgets/imosys_button.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/constants/app_images.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';
import 'package:tiwalire/feature_setting/providers/settings_provider.dart';
import 'package:tiwalire/feature_setting/widgets/profile_card.dart';

class ProfileManagerScreen extends StatelessWidget {
  const ProfileManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    final config = ImosysAppWrapper.of(context);
    final profiles = settingsProvider.profiles;

    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        backgroundColor: Colors.orange[800],
        title: const ImosysTextWidget(
          text: 'Manage Profiles',
          style: TextStyle(color: AppColors.white),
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
              Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const ImosysTextWidget(
                      text: 'CURRENT PROFILE',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepGreen,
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

              const Divider(height: 20, thickness: 2),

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
                        .map(
                          (profile) => ProfileCard(
                            profile: profile,
                            onTap: () =>
                                settingsProvider.updateProfile(profile),
                            showDeleteButton: true,
                          ),
                        ),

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
                        onTap: () => _showAddProfileDialog(
                          context,
                          config,
                          settingsProvider,
                        ),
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

  void _showAddProfileDialog(
    BuildContext context,
    ImosysConfig config,
    SettingsProvider settingsProvider,
  ) {
    final nameController = TextEditingController();
    final ageController = TextEditingController();
    final gradeController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: ImosysTextWidget(
            text: 'ADD NEW PROFILE',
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
                controller: nameController,
                inputType: TextInputType.text,
              ),
              SizedBox(height: config.defaultVerticalMargin),
              ImosysTextField(
                hint: 'Enter Grade e.g Grade B',
                hintFontColor: Colors.grey,
                controller: gradeController,
                inputType: TextInputType.text,
              ),

              SizedBox(height: config.defaultVerticalMargin),
              ImosysTextField(
                hint: 'Enter Age',
                hintFontColor: Colors.grey,
                controller: ageController,
                inputType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ImosysButton(
                  onTap: () => Navigator.pop(context),
                  text: "Cancel",
                  textColor: AppColors.black,
                ),
                const SizedBox(width: 12), // Add spacing between buttons
                TextButton(
                  onPressed: () async {
                    if (nameController.text.isNotEmpty) {
                      final newProfile = Profile(
                        name: nameController.text,
                        avatarPath: AppImages.avatar1,
                        age: int.tryParse(ageController.text) ?? 8,
                        grade: gradeController.text.isNotEmpty
                            ? gradeController.text
                            : 'Grade 3',
                      );

                      await settingsProvider.addProfile(newProfile);
                      Navigator.pop(context);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          duration: const Duration(seconds: 2),
                          backgroundColor: Colors.green,
                          content: ImosysTextWidget(
                            text: 'Profile added successfully!',
                            align: TextAlign.center,
                            style: GoogleFonts.lato(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      );
                    }
                  },
                  child: const ImosysTextWidget(text: 'Add',color: AppColors.deepGreen,),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
