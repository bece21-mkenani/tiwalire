import 'package:flutter/material.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/feature_home/screens/home_page.dart';
import 'package:tiwalire/feature_learn/screens/learn_screen.dart';
import 'package:tiwalire/feature_play/screens/play_screen.dart';
import 'package:tiwalire/feature_setting/screens/settings_screen.dart';
import 'package:tiwalire/feature_study/screens/study_screen.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  // Public method for navigation
  static void navigateTo(BuildContext context, int index) {
    context.findAncestorStateOfType<MainWrapperState>()?.navigateToIndex(index);
  }

  @override
  State<MainWrapper> createState() => MainWrapperState();
}

class MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _screens = [
    const HomeContent(),
    const LearnScreen(),
    const PlayScreen(),
    const StudyScreen(),
    const SettingsScreen(),
  ];

  // Public navigation method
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
      resizeToAvoidBottomInset:false,
      body: SizedBox(
        height:
            MediaQuery.of(context).size.height -
            MediaQuery.of(context).padding.bottom -
            kBottomNavigationBarHeight,
        child: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: _screens,
        ),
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
            label: 'settings',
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
