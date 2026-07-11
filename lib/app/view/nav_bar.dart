import 'package:flutter/material.dart';

import '../../about_me/view/about_me_screen.dart';
import '../../home/view/home_screen.dart';
import '../../projects/view/projects_screen.dart';
import 'package:feisel/core/configs/configs.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int currentIndex = 0;
  List<Widget> pages = [
    HomeScreen(),
    ProjectsScreen(),
    AboutMeScreen(),
    // Dummy(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(me), centerTitle: true),
      body: pages[currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() => currentIndex = index);
        },
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        destinations: <NavigationDestination>[
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: fHomeLabel),
          NavigationDestination(icon: Icon(Icons.work_history_rounded), label: fProjectsLabel),
          NavigationDestination(icon: Icon(Icons.fingerprint_rounded), label: fAboutMeLabel),
          // NavigationDestination(icon: Icon(Icons.fax_rounded), label: 'Dummy'),
        ],
      ),

    );
  }
}
