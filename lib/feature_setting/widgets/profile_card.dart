import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';

class ProfileCard extends StatelessWidget {
  final Profile profile;
  final bool isActive;
  final Function()? onTap;

  const ProfileCard({
    super.key,
    required this.profile,
    this.isActive = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      color: isActive ? Colors.orange[50] : null,
      child: ListTile(
        leading: CircleAvatar(
          radius: 30,
          backgroundImage: AssetImage(profile.avatarPath),
        ),
        title: ImosysTextWidget(
          fontFamily: profile.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isActive ? Colors.orange[800] : null,
          ), text: profile.name,
        ),
        subtitle: ImosysTextWidget(text: '${profile.age} years | ${profile.grade}'),
        trailing: isActive
            ? const Icon(Icons.check_circle, color: Colors.green) 
            : const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}