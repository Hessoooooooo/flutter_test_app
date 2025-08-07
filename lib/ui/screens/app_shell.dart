// lib/ui/screens/app_shell.dart

import 'package:flutter/material.dart';
import 'package:sololeveling/ui/widgets/test_background.dart';
import 'package:sololeveling/ui/screens/quests_screen.dart';
import 'package:sololeveling/ui/screens/trees_screen.dart';
import 'package:sololeveling/ui/screens/status_screen.dart';
import 'package:sololeveling/ui/screens/log_screen.dart';
import 'package:sololeveling/ui/screens/settings_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final PageController _pageController = PageController(initialPage: 2);
  int _currentIndex = 2;

  final List<Widget> _screens = [
    const QuestsScreen(),
    TreesScreen(),
    const StatusScreen(),
    LogScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return SmashHitVoidBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        body: PageView(
          controller: _pageController,
          physics: const BouncingScrollPhysics(),
          onPageChanged: (index) => setState(() => _currentIndex = index),
          children: _screens,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
            setState(() => _currentIndex = index);
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: const Color(0xFFAEEEEE),
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          unselectedLabelStyle: const TextStyle(fontSize: 14),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.flag), label: 'Quests'),
            BottomNavigationBarItem(icon: Icon(Icons.auto_graph), label: 'Trees'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Stats'),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Tracker'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}