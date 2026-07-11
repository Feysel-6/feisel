import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:feisel/core/configs/configs.dart';

class fButton extends StatelessWidget {
  const fButton({super.key, required this.icon, this.onTap, this.toolTip});

  final IconData icon;
  final VoidCallback? onTap;
  final String? toolTip;

  @override
  Widget build(BuildContext context) {
    if (toolTip == null || toolTip!.isEmpty) {
      return _buildButton();
    }

    return Tooltip(
      preferBelow: false,
      verticalOffset: fTooltipVerticalOffset,
      waitDuration: const Duration(milliseconds: fTooltipWaitDuration),
      showDuration: const Duration(seconds: fTooltipShowDuration),
      padding: EdgeInsets.zero,
      margin: EdgeInsets.zero,
      decoration: const BoxDecoration(color: Colors.transparent),
      richMessage: WidgetSpan(
        alignment: PlaceholderAlignment.middle,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(fButtonRadius),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: fButtonBlurSigma, sigmaY: fButtonBlurSigma),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: fButtonPaddingHorizontal,
                vertical: fButtonPaddingVertical,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: fTooltipAlpha),
                borderRadius: BorderRadius.circular(fButtonRadius),
                border: Border.all(
                  color: Colors.white.withValues(alpha: fTooltipBorderAlpha),
                  width: fButtonBorderWidth,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: fTooltipShadowAlpha),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: VerticalTypingText(text: toolTip!),
            ),
          ),
        ),
      ),
      child: _buildButton(),
    );
  }

  Widget _buildButton() {
    return Material(
      color: Colors.white.withValues(alpha: fButtonAlpha),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: fButtonSize,
          height: fButtonSize,
          alignment: Alignment.center,
          child: Icon(icon, color: Colors.white),
        ),
      ),
    );
  }
}

class VerticalTypingText extends StatelessWidget {
  final String text;

  const VerticalTypingText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final letters = text.split('');

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: letters.length.toDouble()),
      duration: Duration(milliseconds: letters.length * fTypingAnimationSpeed),
      curve: Curves.fastOutSlowIn,
      builder: (context, value, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(letters.length, (index) {
            double opacity = (value - index).clamp(0.0, 1.0);
            return Opacity(
              opacity: opacity,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: fTypingTextPadding),
                child: Text(
                  letters[index],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: fontS,
                    letterSpacing: fTooltipLetterSpacing,
                    shadows: [
                      Shadow(
                        color: Colors.black38,
                        offset: Offset(0, 1),
                        blurRadius: 3,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
