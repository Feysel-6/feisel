import 'package:flutter/material.dart';

import '../../core/widgets/rich_text.dart';


class CodeBlock extends StatefulWidget {
  const CodeBlock({super.key});

  @override
  State<CodeBlock> createState() => _CodeBlockState();
}

class _CodeBlockState extends State<CodeBlock>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _slideEditor;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    )..forward();

    _slideEditor = Tween<double>(
      begin: 0.0,
      end: -20.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        AnimatedBuilder(
          animation: _slideEditor,
          builder: (context, child) {
            return Positioned(
              left: _slideEditor.value,
              top: _slideEditor.value,
              child: child!,
            );
          },
          child: const Opacity(
            opacity: 0.4,
            child: EditorCard(isBackground: true),
          ),
        ),
        const EditorCard(isBackground: false),
      ],
    );
  }
}

class EditorCard extends StatelessWidget {
  final bool isBackground;

  const EditorCard({
    super.key,
    required this.isBackground,
  });

  @override
  Widget build(BuildContext context) {
    final btnColors = [Colors.amber, Colors.green, Colors.red];

    return Container(
      width: 400.0,
      height: 250.0,
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          width: 1.0,
          color: Colors.white12,
        ),
        color: const Color(0xFF1E1E1E),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: isBackground
          ? const SizedBox.shrink()
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: btnColors.map((color) {
                return Padding(
                  padding: const EdgeInsets.only(left: 6.0),
                  child: Icon(
                    Icons.circle,
                    size: 12.0,
                    color: color,
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16.0),
          Expanded(
            child: TypeRichText(
              text: TextSpan(
                text: '\$ locate / "truth.dart"\n\n',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontFamily: 'Courier',
                ),
                children: const <TextSpan>[
                  TextSpan(
                    text: '> Scanning . . .\n\n',
                    style: TextStyle(
                      color: Colors.cyanAccent,
                      fontFamily: 'Courier',
                    ),
                  ),
                  TextSpan(
                    text: '> FATAL: No truth is found!\n\n',
                    style: TextStyle(
                      color: Colors.redAccent,
                      fontFamily: 'Courier',
                    ),
                  ),
                  TextSpan(
                    text: "> Truth can only be found in one place: the code!",
                    style: TextStyle(
                      color: Colors.redAccent,
                      fontFamily: 'Courier',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              duration: const Duration(milliseconds: 5000),
            ),
          ),
        ],
      ),
    );
  }
}