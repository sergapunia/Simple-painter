import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/modules/painter/data/canvas_global_key.dart';
import 'package:painter_test_project/src/modules/painter/domain/models/painter_state_model.dart';
import 'package:painter_test_project/src/modules/painter/presentation/widgets/drawing_painter.dart';
import 'package:painter_test_project/src/modules/painter/riverpod/painter_provider.dart';


class CanvasPainter extends ConsumerStatefulWidget {
  const CanvasPainter({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CanvasPainterState();
}

class _CanvasPainterState extends ConsumerState<CanvasPainter> {
  @override
  Widget build(BuildContext context) {
    Painter state = ref.watch(painterProvider);
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: GestureDetector(
          onPanUpdate: ref.read(painterProvider.notifier).onPanUpdate,
          onPanEnd: ref.read(painterProvider.notifier).onPanEnd,
          child: Container(
            key: canvasKey,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(20),
              child: CustomPaint(
                foregroundPainter: DrawingPainter(
                  state.points,
                  state.image == null,
                ),
                child: state.image != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.file(state.image!, fit: BoxFit.cover),
                      )
                    : SizedBox.shrink(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
