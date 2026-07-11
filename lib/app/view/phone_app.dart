import 'package:flutter/material.dart';

import '../../lock/view/lock_screen.dart';
import 'package:feisel/core/configs/configs.dart';
import 'nav_bar.dart';

class PhoneApp extends StatefulWidget {
  const PhoneApp({super.key});

  @override
  State<PhoneApp> createState() => _PhoneAppState();
}

class _PhoneAppState extends State<PhoneApp> {
  bool unlocked = false;

  @override
  Widget build(BuildContext context) {
    return MediaQuery.removePadding(
      context: context,
      removeBottom: true,
      removeLeft: true,
      removeRight: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: fPrimarySeedColor,
          useMaterial3: true,
        ),
        home: _buildHomeWidget(),
      ),
    );
  }

  Widget _buildHomeWidget() {
    if (!unlocked) {
      return LockScreen(
        onUnlocked: () {
          setState(() {
            unlocked = true;
          });
        },
      );
    }
    return const NavBar();
  }
}