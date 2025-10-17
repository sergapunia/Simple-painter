import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/core/presentation/widgets/icon_svg.dart';
import 'package:painter_test_project/src/modules/painter/presentation/widgets/colors_paint_menu.dart';
import 'package:painter_test_project/src/modules/painter/riverpod/painter_provider.dart';

class ColorsPaintButton extends ConsumerStatefulWidget {
  const ColorsPaintButton({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ColorsPaintButtonState();
}

class _ColorsPaintButtonState extends ConsumerState<ColorsPaintButton> {
  void _showColorMenu() {
    showDialog(
      context: context,
      builder: (dialogContext) => ColorsPaintMenu(dialogContext: dialogContext),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentColor = ref.watch(painterProvider).drawingColor;
    return GestureDetector(
      onTap: () {
        _showColorMenu();
      },
      child: Container(
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: currentColor == Colors.black
              ? Colors.white.withAlpha(51)
              : currentColor,
          borderRadius: BorderRadius.circular(100),
        ),
        child: IconFromImage(
          asset: "assets/svg/pallete.svg",
          type: TypeImage.svg,
        ),
      ),
    );
  }
}
