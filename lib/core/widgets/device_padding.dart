import 'package:feisel/core/configs/configs.dart';
import 'package:flutter/material.dart';

class fDevicePadding extends StatelessWidget {
  const fDevicePadding({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(medium, appHeight, medium, medium),
      child: child,
    );
  }
}
