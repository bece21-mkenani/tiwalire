import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/back_end/providers/app_data_provider.dart';
import 'package:tiwalire/back_end/providers/user_provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/constants/app_images.dart';
import 'package:tiwalire/constants/strings.dart';
import 'package:tiwalire/feature_home/screens/main_screen.dart';
import 'package:tiwalire/feature_home/widgets/greeting_widgets.dart';
import 'package:tiwalire/feature_home/widgets/nav_buttons.dart';
import 'package:tiwalire/feature_home/widgets/progress_indicator.dart';
import 'package:tiwalire/feature_home/widgets/slider.dart';
import 'package:tiwalire/feature_setting/screens/profile_manager_screen.dart';
import 'package:tiwalire/utilities/slide_left.dart';


class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final activeUser = Provider.of<UserProvider>(context).activeUser;
    if (activeUser == null) {
      return const ProfileManagerScreen();
    }
    return const HomeContent();
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});
  @override
  Widget build(BuildContext context) {
    final config = ImosysAppWrapper.of(context);
    final activeUser = Provider.of<UserProvider>(context).activeUser!;

    return Scaffold(
      backgroundColor: AppColors.scafordbgcolor,
      appBar: AppBar(
        backgroundColor: AppColors.tertiary,
        title: ImosysTextWidget(
          text: Strings.featureHome,
          color: AppColors.white,
          size: 24,
          fontWeight: FontWeight.bold,
          fontFamily: GoogleFonts.poppins().fontFamily,
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.account_circle_outlined,
              size: 30,
              color: Colors.white,
            ),
            onPressed: () {
              Navigator.push(
                context,
                SlideLeftRoute(page: const ProfileManagerScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            GreetingWidget(name: activeUser.name),
            const SizedBox(height: 25),
            const NativeAutoCarousel(
              imagePaths: [
                AppImages.image0,
                AppImages.image1,
                AppImages.image2,
              ],
            ),
            SizedBox(height: config.defaultVerticalMargin),
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                children: [
                  NavButton(
                    context: context,
                    label: '📚 Learn',
                    color: Colors.blue,
                    icon: Icons.book,
                    onTap: () => AppShell.navigateTo(context, 1),
                  ),
                  NavButton(
                    context: context,
                    label: '🎮 Play',
                    color: Colors.green,
                    icon: Icons.gamepad,
                    onTap: () => AppShell.navigateTo(context, 2),
                  ),
                  NavButton(
                    context: context,
                    label: '📖 Study',
                    color: Colors.orange.shade400,
                    icon: Icons.bookmark_add,
                    onTap: () => AppShell.navigateTo(context, 3),
                  ),
                  NavButton(
                    context: context,
                    label: '⚙ Settings',
                    color: Colors.purple,
                    icon: Icons.settings,
                    onTap: () => AppShell.navigateTo(context, 4),
                  ),
                ],
              ),
            ),
            ValueListenableBuilder(
              valueListenable: Hive.box('progressBox').listenable(keys: [activeUser.id]),
              builder: (context, box, widget) {
              
                final appData = AppDataProvider(userId: activeUser.id);
                return DailyProgress(completed: appData.dailyTargetText);
              },
            ),
          ],
        ),
      ),
    );
  }
}
