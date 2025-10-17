import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomAppBar extends ConsumerStatefulWidget {
  const CustomAppBar({super.key, required this.body});
  final Widget body;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends ConsumerState<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        InnerShadowContainer(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.13,
          child: widget.body,
        ),
      ],
    );
  }
}

class InnerShadowContainer extends StatelessWidget {
  final double width;
  final double height;
  final Widget child;

  const InnerShadowContainer({
    super.key,
    required this.width,
    required this.height,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    BorderRadius borderRadius = BorderRadius.only(
      bottomLeft: Radius.circular(12),
      bottomRight: Radius.circular(12),
    );
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: borderRadius,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: Color.fromARGB(2, 196, 196, 196),
                boxShadow: [
                  BoxShadow(
                    color: Color.fromARGB(76, 96, 68, 144),
                    blurRadius: 10,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: Align(alignment: Alignment.bottomCenter, child: child),
            ),
          ),
          IgnorePointer(
            child: ClipRRect(
              borderRadius: borderRadius,
              child: CustomPaint(
                size: Size(width, height),
                painter: InnerShadowPainter(
                  shadowColor: Color.fromARGB(51, 227, 227, 227),
                  blurRadius: 30.0,
                  borderRadius: 24,
                  borderSize: 4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class InnerShadowPainter extends CustomPainter {
  final Color shadowColor;
  final double blurRadius;
  final double borderRadius;
  final double borderSize;

  InnerShadowPainter({
    required this.shadowColor,
    required this.blurRadius,
    required this.borderRadius,
    required this.borderSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));
    final Paint shadowPaint = Paint()
      ..color = shadowColor
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurRadius);
    canvas.saveLayer(rect, Paint());
    canvas.drawRRect(rrect, shadowPaint);
    final Paint clearPaint = Paint()
      ..blendMode = BlendMode.clear
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurRadius / 2);
    canvas.drawRRect(rrect.deflate(borderSize), clearPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant InnerShadowPainter oldDelegate) {
    return oldDelegate.shadowColor != shadowColor ||
        oldDelegate.blurRadius != blurRadius ||
        oldDelegate.borderRadius != borderRadius ||
        oldDelegate.borderSize != borderSize;
  }
}
