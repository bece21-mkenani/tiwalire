import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/feature_setting/providers/settings_provider.dart';
import 'package:tiwalire/feature_setting/widgets/profile_header.dart';
import 'package:tiwalire/feature_setting/widgets/setting_tile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange[800],
        title: const ImosysTextWidget(
          text: 'Settings',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFF8E1), Color(0xFFFFECB3)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Profile Header
              const ProfileHeader(),

              // Settings List
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    // Section Header
                    Padding(
                      padding: const EdgeInsets.only(left: 16, bottom: 8),
                      child: ImosysTextWidget(
                        text: 'APP SETTINGS',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange[800],
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),

                    // Settings Cards
                    Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: settingsProvider.getSettings(context).map((
                          setting,
                        ) {
                          return SettingTile(setting: setting);
                        }).toList(),
                      ),
                    ),

                    // Parental Mode Status
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 20,
                        left: 16,
                        bottom: 8,
                      ),
                      child: ImosysTextWidget(
                        text: 'PARENTAL CONTROLS',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange[800],
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                    Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: SwitchListTile(
                        subtitle: const ImosysTextWidget(
                            text: "Restrict certain app features"),
                        secondary: const Icon(
                          Icons.family_restroom,
                          color: Colors.purple,
                        ),
                        value: settingsProvider.parentalMode,
                        onChanged: (value) =>
                            settingsProvider.toggleParentalMode(),
                      ),
                    ),

                    // Sound Settings
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 20,
                        left: 16,
                        bottom: 8,
                      ),
                      child: ImosysTextWidget(
                        text: 'SOUND & AUDIO',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange[800],
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                    Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: SwitchListTile(
                        subtitle: const ImosysTextWidget(text: "Enable/disable app sounds"),
                        secondary: const Icon(
                          Icons.volume_up,
                          color: Colors.orange,
                        ),
                        value: settingsProvider.soundEnabled,
                        onChanged: (value) => settingsProvider.toggleSound(),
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
}
