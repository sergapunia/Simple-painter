import 'package:flutter/material.dart';

class GradientStrokeShadowText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  const GradientStrokeShadowText({
    Key? key,
    required this.text,
    this.fontSize,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Gradient gradient = LinearGradient(
      colors: [
        Color.fromARGB(255, 137, 36, 231),
        Color.fromARGB(255, 106, 70, 249),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Stack(
      children: [
        Text(
          text,
          style: TextStyle(
            fontFamily: "PressStart2P",
            fontSize: fontSize ?? 20,
            foreground: Paint()
              ..shader = gradient.createShader(Rect.fromLTWH(0, 0, 200, 70))
              ..style = PaintingStyle.stroke
              ..strokeWidth = 6
              ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4),
          ),
        ),
        Text(
          text,
          style: TextStyle(
            fontFamily: "PressStart2P",
            fontSize: fontSize ?? 20,
            color: color ?? Colors.white,
          ),
        ),
      ],
    );
  }
}
