import 'dart:ui';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:feisel/core/widgets/device_padding.dart';
import 'package:flutter/material.dart';

import 'code_bloc.dart';
import 'intro.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final CarouselSliderController buttonCarouselController =
      CarouselSliderController();

  double _glassProgress = 0.0;
  late AnimationController _controller;


  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 3000),
    )..forward();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(color: Colors.black87),
        fDevicePadding(
          child: Column(
            children: [
              NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification is ScrollUpdateNotification) {
                    setState(() {
                      double delta = notification.scrollDelta?.abs() ?? 0.0;
                      _glassProgress = (delta / 15.0).clamp(0.0, 1.0);
                    });
                  } else if (notification is ScrollEndNotification) {
                    setState(() {
                      _glassProgress = 0.0;
                    });
                  }
                  return false;
                },
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5.0),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          curve: Curves.easeOut,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(
                              alpha: _glassProgress * 0.15,
                            ),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withValues(
                                alpha: _glassProgress * 0.2,
                              ),
                              width: 1.5,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(
                                sigmaX: _glassProgress * 12.0,
                                sigmaY: _glassProgress * 12.0,
                              ),
                              child: const SizedBox.expand(),
                            ),
                          ),
                        ),
                      ),
                    ),

                    CarouselSlider(
                      items: [Intro(), CodeBlock()],
                      carouselController: buttonCarouselController,
                      options: CarouselOptions(
                        autoPlay: false,
                        enlargeCenterPage: true,
                        viewportFraction: 1,
                        aspectRatio: 1.5,
                        initialPage: 0,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

