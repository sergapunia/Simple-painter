import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum TypeImage { svg, png }

class IconFromImage extends ConsumerWidget {
  const IconFromImage({
    super.key,
    required this.asset,
    this.radius,
    required this.type,
    this.color,
    this.h,
    this.w,
  });

  final double? h;
  final double? w;
  final String asset;
  final double? radius;
  final TypeImage type;
  final Color? color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    switch (type) {
      case TypeImage.svg:
        return SvgPicture.asset(
          asset,
          fit: BoxFit.fill,
          height: radius,
          width: radius,
          colorFilter:
              color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
        );
      case TypeImage.png:
        return Image.asset(
          asset,
          fit: BoxFit.fill,
          height: radius ?? h,
          width: radius ?? w,
        );
    }
  }
}
