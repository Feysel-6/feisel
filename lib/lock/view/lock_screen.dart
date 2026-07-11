import 'package:feisel/core/configs/configs.dart';
import 'package:feisel/app/view/nav_bar.dart';
import 'package:feisel/core/widgets/button.dart';
import 'package:feisel/core/widgets/lock_clock.dart';
import 'package:flutter/material.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key, required this.onUnlocked});

  //todo: move this to a bloc
  final VoidCallback onUnlocked;


  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> lockIcon;
  late Animation<double> clock;
  late Animation<double> leftButton;
  late Animation<double> rightButton;

  late Animation<double> opacityAnimation;


  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: fSplashDuration),
    );

    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const NavBar()),
        );
      }
    });

    opacityAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );

    lockIcon = Tween<double>(begin: 0, end: -fLockAnimOffset).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
    );

    clock = Tween<double>(begin: 0, end: -fLockAnimOffset).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
    );

    leftButton = Tween<double>(begin: 0, end: -fLockAnimOffset).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
    );

    rightButton = Tween<double>(begin: 0, end: fLockAnimOffset).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
    );
  }

  void unlock() {
    controller.forward();
    widget.onUnlocked();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return
     GestureDetector(
      behavior: HitTestBehavior.opaque,
      onVerticalDragEnd: (_) {
        unlock();
      },
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          return Scaffold(
            body: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(Assets.fBackgroundImage),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: fLockIconTop,
                  child: Opacity(
                    opacity: opacityAnimation.value,
                    child: Transform.translate(
                      offset: Offset(0, lockIcon.value),
                      child: const Icon(
                        Icons.lock_rounded,
                        color: Colors.white,
                        size: fLockIconSize,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: fLockClockTop,
                  child: Opacity(
                    opacity: opacityAnimation.value,
                    child: Transform.translate(
                      offset: Offset(0, clock.value),
                      child: const fLockClock(),
                    ),
                  ),
                ),
                Positioned(
                  left: fLockButtonsHorizontalPadding,
                  bottom: fLockButtonsBottom,
                  right: fLockButtonsHorizontalPadding,
                  child: Opacity(
                    opacity: opacityAnimation.value,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Transform.translate(
                          offset: Offset(leftButton.value, 0),
                          child: fButton(
                            icon: Icons.work_history_rounded,
                            onTap: () {},
                            toolTip: fProjectsTooltip,
                          ),
                        ),
                        Transform.translate(
                          offset: Offset(rightButton.value, 0),
                          child: fButton(
                            icon: Icons.fingerprint_rounded,
                            toolTip: fAboutMeTooltip,
                          ),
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
