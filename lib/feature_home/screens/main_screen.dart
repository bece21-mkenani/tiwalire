import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/back_end/providers/app_data_provider.dart';
import 'package:tiwalire/back_end/providers/user_provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/feature_home/screens/home_page.dart';
import 'package:tiwalire/feature_learn/screens/learn_screen.dart';
import 'package:tiwalire/feature_play/screens/play_screen.dart';
import 'package:tiwalire/feature_setting/screens/profile_manager_screen.dart';
import 'package:tiwalire/feature_setting/screens/settings_screen.dart';
import 'package:tiwalire/feature_study/screens/study_screen.dart';

// This widget remains the same. It decides which screen to show based on login status.
class MainWrapper extends StatelessWidget {
  const MainWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final activeUser = Provider.of<UserProvider>(context).activeUser;

    if (activeUser == null) {
      return const ProfileManagerScreen();
    }

    return ChangeNotifierProvider(
      create: (_) => AppDataProvider(userId: activeUser.id),
      child: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  static void navigateTo(BuildContext context, int index) {
    context.findAncestorStateOfType<_AppShellState>()?.navigateToIndex(index);
  }

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _screens = [
    const HomeContent(),
    const LearnScreen(),
    const PlayScreen(),
    const StudyScreen(),
    const SettingsScreen(),
  ];
  void navigateToIndex(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.jumpToPage(index);
  }

  void _onItemTapped(int index) => navigateToIndex(index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.alph,
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.deepGreen,
        unselectedItemColor: AppColors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Learn'),
          BottomNavigationBarItem(icon: Icon(Icons.gamepad), label: 'Play'),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_add),
            label: 'Study',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
