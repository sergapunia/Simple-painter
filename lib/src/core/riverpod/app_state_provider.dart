import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:painter_test_project/src/modules/galery/domain/models/galery_item_model.dart';
import 'package:painter_test_project/src/modules/painter/riverpod/painter_provider.dart';

// Состояние приложение, определяющие на какой вкладке находится юзер

enum AppStateProvider { galery, painting, editing }

final appStateProvider =
    StateNotifierProvider<PainterStateNotifier, AppStateProvider>(
      (ref) => PainterStateNotifier(ref: ref),
    );

class PainterStateNotifier extends StateNotifier<AppStateProvider> {
  Ref ref;
  PainterStateNotifier({required this.ref}) : super(AppStateProvider.galery);
  void toGalery() {
    state = AppStateProvider.galery;
  }

  void toPainting() {
    state = AppStateProvider.painting;
  }

  void toEditing(GaleryItemModel item, File? image) {
    ref.read(painterProvider.notifier).setGaleryItemToEditing(item, image);
    state = AppStateProvider.editing;
  }
}
