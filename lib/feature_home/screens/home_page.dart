import 'package:flutter/material.dart';
import 'package:tiwalire/feature_home/screens/play_screen.dart';
import 'package:tiwalire/feature_home/screens/achievments_screen.dart';
import 'package:tiwalire/feature_home/widgets/greeting_widgets.dart';
import 'package:tiwalire/feature_home/screens/ai_help_screen.dart';
import 'package:tiwalire/feature_home/widgets/nav_buttons.dart';
import 'package:tiwalire/feature_home/screens/settings_screen.dart';
import 'package:tiwalire/feature_home/widgets/progress_indicator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomePage> {
  int _currentIndex = 0;

  // nwill implement navigation logic here

  void _onTabTapped(int index) {
    if (index != 0) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => _getScreenForIndex(index)),
      );
    }
  }

  Widget _getScreenForIndex(int index) {
    switch (index) {
      case 1:
        return const PlayScreen();
      case 2:
        return const AchievmentsScreen();
      case 3:
        return const SettingsScreen();
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        title: const Text('TiwalireApp',style: TextStyle(
          fontSize: 26,
        ),),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle_outlined,size:36),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const GreetingWidget(name: '(Kenani)'),
            const SizedBox(height: 25),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  NavButton(
                    context: context,
                    label: '📚 Learn',
                    color: Colors.blue,
                    icon: Icons.book,
                    onTap: () {},
                  ),
                  NavButton(
                    context: context,
                    label: '🎮 Play',
                    color: Colors.green,
                    icon: Icons.gamepad,
                    onTap: () {},
                  ),
                  NavButton(
                    context: context,
                    label: '🏆 Achievements',
                    color: Colors.orange,
                    icon: Icons.emoji_events,
                    onTap: () {

                    },
                  ),
                  NavButton(
                    context: context,
                    label: '🤖 AI',
                    color: Colors.indigo,
                    icon: Icons.auto_awesome,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AiHelpScreen(),
                        ),
                      );
                    },
                  ),
                  NavButton(
                    context: context,
                    label: '⚙ Settings',
                    color: Colors.purple,
                    icon: Icons.settings,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SettingsScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const DailyProgress(completed: 2, total: 5),
          ],
        ),
      ),
      // bottom navigation bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.gamepad), label: 'Play'),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events),
            label: 'Achievements',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
