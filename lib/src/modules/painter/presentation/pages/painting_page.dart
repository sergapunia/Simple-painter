import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/modules/painter/presentation/widgets/canvas_painter.dart';
import 'package:painter_test_project/src/modules/painter/presentation/widgets/tools_body.dart';

class PaintingPage extends ConsumerStatefulWidget {
  const PaintingPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PaintingPageState();
}

class _PaintingPageState extends ConsumerState<PaintingPage> {
  @override
  Widget build(BuildContext context) {
    return Column(children: [ToolsBody(), CanvasPainter()]);
  }
}
