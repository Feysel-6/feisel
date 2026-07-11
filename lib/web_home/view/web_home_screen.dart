import 'package:device_frame_plus/device_frame_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:video_player/video_player.dart';

import '../../core/configs/configs.dart';
import '../../core/widgets/responsive_widget.dart';
import '../../lock/view/lock_screen.dart';
import '../../app/view/phone_app.dart';

class WebHomeScreen extends StatefulWidget {
  const WebHomeScreen({super.key});

  @override
  State<WebHomeScreen> createState() => _WebHomeScreenState();
}

class _WebHomeScreenState extends State<WebHomeScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(Assets.fBackgroundVid)
      ..initialize().then((_) {
        _controller.setVolume(0.0);
        _controller.setLooping(true);
        _controller.play();
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(fLogoPadding),
          child: SvgPicture.asset(Assets.fLogo, height: fLogoSize, width: fLogoSize),
        ),
        title: const Text(
          fWebTitle,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: fontM,
          ),
        ),
        centerTitle: false,
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.menu))],
      ),
      body: Stack(
        children: [
          SizedBox.expand(
            child: _controller.value.isInitialized
                ? FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _controller.value.size.width,
                      height: _controller.value.size.height,
                      child: VideoPlayer(_controller),
                    ),
                  )
                : Container(color: Colors.black),
          ),
          SafeArea(
            child: fResponsiveWidget(
              desktop: buildDesktop(),
              mobile: buildMobile(),
              tablet: buildTablet(),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMobile() => const Center(child: Text(fMobilePlaceholder));

  Widget buildTablet() => const Center(child: Text(fTabletPlaceholder));

  Widget buildDesktop() => Center(
    child: DeviceFrame(
      device: Devices.android.samsungGalaxyS20,
      screen: const PhoneApp(),

  ),
  );
}
