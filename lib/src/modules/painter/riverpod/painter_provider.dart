import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:painter_test_project/src/core/domain/services/file_bytes_converter_service.dart';
import 'package:painter_test_project/src/core/domain/services/share_service.dart';
import 'package:painter_test_project/src/modules/media_module/domain/repository/file_functions_repo.dart';
import 'package:painter_test_project/src/modules/media_module/domain/use_case/picker_use_case.dart';
import 'package:painter_test_project/src/modules/painter/data/canvas_global_key.dart';
import 'package:painter_test_project/src/modules/painter/domain/models/driwing_point.dart';
import 'package:painter_test_project/src/modules/galery/domain/models/galery_item_model.dart';
import 'package:painter_test_project/src/modules/galery/riverpod/galery_state.dart';
import 'package:painter_test_project/src/core/riverpod/app_state_provider.dart';
import 'package:painter_test_project/src/modules/painter/domain/models/painter_state_model.dart';

// Состояние пэинтера, с помощью которого взаимодействуем с канвасом , сохраняем и редактируем изображения

final painterProvider = StateNotifierProvider<PainterNotifier, Painter>(
  (ref) => PainterNotifier(ref: ref),
);

class PainterNotifier extends StateNotifier<Painter> {
  Ref ref;
  PainterNotifier({required this.ref}) : super(Painter.defaultConfig());

  static const double eraseRadius = 10.0;

  void removeCurrentEditingItem() {
    ref.read(galeryProvider.notifier).removeItemWithId(state.editingItemId);
    ref.read(appStateProvider.notifier).toGalery();
  }

  void setGaleryItemToEditing(GaleryItemModel item, File? image) {
    state = Painter.defaultConfig().copyWith(
      points: item.points,
      image: image,
      editingItemId: item.id,
    );
  }

  Future<void> sharePaint() async {
    Uint8List? buffer = await FileFunctionsRepo.saveUint8FromPainter(
      state.points,
      state.image,
    );
    if (buffer != null) {
      await ShareService.shareImage(
        await FileBytesConverterService.convertUint8ListToFile(buffer),
      );
    }
  }

  Future<File?> saveImageToGallery() async {
    Uint8List? buffer = await FileFunctionsRepo.saveUint8FromPainter(
      state.points,
      state.image,
    );
    if (buffer != null) {
      final result = await ImageGallerySaverPlus.saveImage(
        buffer,
        quality: 100,
        name: 'drawing_${DateTime.now().millisecondsSinceEpoch}',
      );
      if (result['isSuccess'] == true) {
        final savedPath = result['filePath'] ?? result['uri'];
        if (savedPath != null) {
          return File(savedPath);
        }
      }
    }
    return null;
  }

  void canselPainter() {
    ref.read(appStateProvider.notifier).toGalery();
    state = Painter.defaultConfig();
  }

  void cleanPoint(int point) {
    List<DriwingPoint> old = [...state.points];
    old.removeAt(point);
    state = state.copyWith(points: old);
  }

  void onPanUpdate(DragUpdateDetails details) {
    final Offset localPosition = details.localPosition;
    bool isInside = _isPointInside(localPosition);
    if (!isInside) return;

    if (state.isCleaner) {
      List<int> toRemove = [];
      for (int i = 0; i < state.points.length; i++) {
        final point = state.points[i].point;
        if (point != null) {
          double distance = (point - localPosition).distance;
          if (distance < eraseRadius) {
            toRemove.add(i);
          }
        }
      }
      for (int index in toRemove.reversed) {
        state.points.removeAt(index);
      }
      state = state.copyWith(points: state.points);
    } else {
      _addOffset(
        DriwingPoint(
          point: localPosition,
          color: state.drawingColor,
          strokeWidth: state.strokeWidth,
        ),
      );
    }
  }

  bool _isPointInside(Offset localPosition) {
    final RenderBox? renderBox =
        canvasKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      final Size canvasSize = renderBox.size;
      return localPosition.dx >= 0 &&
          localPosition.dx <= canvasSize.width &&
          localPosition.dy >= 0 &&
          localPosition.dy <= canvasSize.height;
    }
    return false;
  }

  void _addOffset(DriwingPoint offset) {
    List<DriwingPoint> points = [...state.points];
    points.add(offset);
    state = state.copyWith(points: points);
  }

  void onPanEnd(DragEndDetails details) {
    if (!state.isCleaner) {
      _addOffset(
        DriwingPoint(
          point: null,
          color: state.drawingColor,
          strokeWidth: state.strokeWidth,
        ),
      );
    }
  }

  void clear() {
    state = state.copyWith(points: []);
  }

  Future<void> setImageBack() async {
    File? file = await PickerUseCase.pickImageFromGalery();
    state = state.copyWith(image: file);
  }

  void setColorPain(Color? color) {
    if (color != null) {
      state = state.copyWith(drawingColor: color);
    }
  }

  void setIsCleaner(bool isCleaner) {
    state = state.copyWith(isCleaner: isCleaner);
  }
}
