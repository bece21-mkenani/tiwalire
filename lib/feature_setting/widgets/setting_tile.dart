import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';

class SettingTile extends StatelessWidget {
  final SettingItem setting;

  const SettingTile({super.key, required this.setting});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: setting.color.withOpacity(0.2),
          shape: BoxShape.circle,
        ),
        child: Icon(setting.icon, color: setting.color),
      ),
      title: ImosysTextWidget(
        text: setting.title,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: setting.onTap,
    );
  }
}
