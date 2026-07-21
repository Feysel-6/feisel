import 'package:feisel/app/bloc/app_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../home/view/home_screen.dart';
import '../../lock/view/lock_screen.dart';
import 'package:feisel/core/configs/configs.dart';

class PhoneApp extends StatefulWidget {
  const PhoneApp({super.key});

  @override
  State<PhoneApp> createState() => _PhoneAppState();
}

class _PhoneAppState extends State<PhoneApp> {

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppBloc(),
      child: MediaQuery.removePadding(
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
      ),
    );
  }

  Widget _buildHomeWidget() {
    return BlocBuilder<AppBloc, AppState>(builder: (context, state){
      if (state.status == AppStatus.locked) {
        return LockScreen(onUnlocked: (){
          setState(() {
            context.read<AppBloc>().add(AppUnlockRequested());
          });
        });
      } else {
        return HomeScreen();
      }
    });
  }
}