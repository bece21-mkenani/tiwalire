import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/back_end/providers/user_provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/feature_setting/widgets/profile_card.dart';

class ProfileManagerScreen extends StatelessWidget {
  const ProfileManagerScreen({super.key});

  void _showAddUserDialog(BuildContext context) {
    final nameController = TextEditingController();
    final ageController = TextEditingController();
    final gradeController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const ImosysTextWidget(
            text: 'Add New Profile',
            size: 20,
            color: AppColors.deepGreen,
          ),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Name"),
                  validator: (val) =>
                      val!.isEmpty ? 'Please enter a name' : null,
                ),
                TextFormField(
                  controller: ageController,
                  decoration: const InputDecoration(labelText: "Age"),
                  keyboardType: TextInputType.number,
                  validator: (val) =>
                      val!.isEmpty ? 'Please enter an age' : null,
                ),
                TextFormField(
                  controller: gradeController,
                  decoration: const InputDecoration(labelText: "Grade / Class"),
                  validator: (val) =>
                      val!.isEmpty ? 'Please enter a grade' : null,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const ImosysTextWidget(
                text: 'Cancel',
                size: 16,
                color: AppColors.black,
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Provider.of<UserProvider>(context, listen: false).addUser(
                    name: nameController.text,
                    age: int.parse(ageController.text),
                    grade: gradeController.text,
                  );
                  Navigator.pop(dialogContext);
                }
              },
              child: const ImosysTextWidget(
                text: 'Add',
                size: 16,
                color: AppColors.deepGreen,
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scafordbgcolor,
      appBar: AppBar(
        backgroundColor: AppColors.tertiary,
        title: const ImosysTextWidget(
          text: 'Manage Profiles',
          size: 24,
          color: AppColors.white,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          final users = userProvider.allUsers;
          final activeUser = userProvider.activeUser;
          final otherUsers = users
              .where((u) => u.id != activeUser?.id)
              .toList();

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ImosysTextWidget(
                  text: 'CURRENT PROFILE',
                  size: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepGreen,
                  align: TextAlign.center,
                ),
                if (activeUser != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ProfileCard(
                      user: activeUser,
                      isActive: true,
                      onTap: () {},
                    ),
                  ),
                const SizedBox(height: 10),
                const Divider(height: 4),
                const SizedBox(height: 20),
                const ImosysTextWidget(
                  text: 'Switch Profile',
                  size: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepGreen,
                  align: TextAlign.start,
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: otherUsers.length,
                    itemBuilder: (context, index) {
                      final user = otherUsers[index];
                      return ProfileCard(
                        user: user,
                        isActive: false,
                        onTap: () {
                          userProvider.setActiveUser(user);
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed: () => _showAddUserDialog(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.deepGreen,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.add, color: Colors.white),
                        SizedBox(width: 8),
                        ImosysTextWidget(
                          text: "Add New Profile",
                          size: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
