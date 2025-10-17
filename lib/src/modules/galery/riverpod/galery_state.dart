import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:painter_test_project/src/core/domain/services/file_bytes_converter_service.dart';
import 'package:painter_test_project/src/modules/auth/domain/repository/cashe_galery_use_repo.dart';
import 'package:painter_test_project/src/modules/notifications/domain/use_case/notification_use_case.dart';
import 'package:painter_test_project/src/modules/painter/data/canvas_global_key.dart';
import 'package:painter_test_project/src/modules/galery/riverpod/loading_galery_provider.dart';
import 'package:painter_test_project/src/modules/painter/domain/models/painter_state_model.dart';
import 'package:uuid/uuid.dart';
import 'package:painter_test_project/src/modules/auth/riverpod/uid_firebase_state.dart';
import 'package:painter_test_project/src/modules/galery/domain/models/galery_item_model.dart';
import 'package:painter_test_project/src/modules/galery/domain/repository/firebase_galery_repo.dart';
import 'package:painter_test_project/src/modules/painter/riverpod/painter_provider.dart';

// Состояние галереи с методами для взаимодействия с элементами галереи
// Здесь же методы кэширования

final galeryProvider =
    StateNotifierProvider<GaleryNotifier, List<GaleryItemModel>>(
      (ref) => GaleryNotifier(ref: ref),
    );

class GaleryNotifier extends StateNotifier<List<GaleryItemModel>> {
  final FirebaseGaleryRepo _repo = FirebaseGaleryRepo();
  final CasheGaleryRepo _casheRepo = CasheGaleryRepo();
  Ref ref;
  GaleryNotifier({required this.ref}) : super([]) {
    init();
  }
  Future<void> init() async {
    state = _casheRepo.getAllItems();
    _repo.getAllItemsForUserStream(ref.read(uidUserFirebase)!).listen((items) {
      state = items;
      _casheRepo.saveListItems(items);
    });
  }

  Future<void> removeItemWithId(String? id) async {
    if (id == null) {
      return;
    }
    await _repo.remuveItemFromGalery(ref.read(uidUserFirebase)!, id);
  }

  Future<void> saveNewItem() async {
    Painter state = ref.read(painterProvider).copyWith();
    ref.read(painterProvider.notifier).canselPainter();
    ref
        .read(loadingItemGalery.notifier)
        .update((o) => LoadingGaleryState.withId(state.editingItemId));
    List<String>? imgStr;
    if (state.image != null) {
      imgStr = await FileBytesConverterService.saveFileAsBytesChanks(
        state.image!,
      );
    }
    Size? originalSize = canvasKey.currentContext?.size;
    GaleryItemModel item = GaleryItemModel(
      userId: ref.read(uidUserFirebase)!,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      updatedAt: DateTime.now().millisecondsSinceEpoch,
      id: state.editingItemId ?? Uuid().v4(),
      points: state.points,
      image: imgStr,
      originalSize: originalSize,
    );
    ref.read(painterProvider.notifier).saveImageToGallery();
    if (state.editingItemId != null) {
      await _editItem(item);
    } else {
      await _addItem(item);
    }
    ref
        .read(loadingItemGalery.notifier)
        .update((o) => LoadingGaleryState.empty());
    NotifUseCase.sendNotification();
  }

  Future<void> _editItem(GaleryItemModel item) async {
    await _repo.editItemGalery(item);
  }

  Future<void> _addItem(GaleryItemModel item) async {
    await _repo.addNewGaleryItem(item);
  }
}
