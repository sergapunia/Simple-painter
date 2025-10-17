import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/modules/painter/data/colors_painter.dart';
import 'package:painter_test_project/src/modules/painter/riverpod/painter_provider.dart';

class ColorsPaintMenu extends ConsumerWidget {
  const ColorsPaintMenu({super.key, required this.dialogContext});
  final BuildContext dialogContext;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AlertDialog(
      content: Wrap(
        spacing: 8.0,
        runSpacing: 8.0,
        children: colorsPainter
            .map((color) => itemColor(ref, color, dialogContext))
            .toList(),
      ),
    );
  }

  Widget itemColor(WidgetRef ref, Color color, BuildContext dialogContext) {
    final isSelected = color == ref.read(painterProvider).drawingColor;
    return GestureDetector(
      onTap: () {
        ref.read(painterProvider.notifier).setColorPain(color);
        Navigator.pop(dialogContext);
      },
      child: Container(
        height: 30,
        width: 30,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: isSelected ? Colors.black : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: isSelected
            ? const Icon(Icons.check, color: Colors.white, size: 16)
            : null,
      ),
    );
  }
}
