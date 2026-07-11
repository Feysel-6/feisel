import 'package:flutter/material.dart';

import 'dart:async';

import 'package:feisel/core/configs/configs.dart';
import 'package:feisel/utils/helpers/helper_functions.dart';

class fLockClock extends StatefulWidget {
  const fLockClock({super.key});

  @override
  State<fLockClock> createState() => _fLockClockState();
}

class _fLockClockState extends State<fLockClock> {
  late Timer _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(
      const Duration(minutes: 1),
          (_) => setState(() {}),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          fHelp.formatHour(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: fontXXL,
            height: fLockClockTimeHeight,
          ),
        ),
        Text(
          fHelp.formatMinute(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: fontXXL,
            height: fLockClockTimeHeight,
          ),
        ),
        Text(
          fHelp.formatDate(),
          style: TextStyle(
            color: Colors.white.withValues(alpha: fLockClockDateAlpha),
            fontWeight: FontWeight.w500,
            letterSpacing: fLockClockDateLetterSpacing,
          ),
        ),
      ],
    );
  }
}
