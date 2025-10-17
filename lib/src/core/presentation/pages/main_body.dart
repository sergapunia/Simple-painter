import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/modules/galery/presentation/pages/paint_galery.dart';
import 'package:painter_test_project/src/modules/painter/presentation/pages/painting_page.dart';
import 'package:painter_test_project/src/core/riverpod/app_state_provider.dart';

// Тело главного экрана, зависимое от состояния приложения

class MainBody extends ConsumerStatefulWidget {
  const MainBody({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MainBodyState();
}

class _MainBodyState extends ConsumerState<MainBody> {
  @override
  Widget build(BuildContext context) {
    AppStateProvider state = ref.watch(appStateProvider);
    return state == AppStateProvider.galery ? PaintGalery() : PaintingPage();
  }
}
