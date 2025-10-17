import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/core/presentation/widgets/icon_svg.dart';
import 'package:painter_test_project/src/modules/auth/domain/use_case/auth_use_case.dart';
import 'package:painter_test_project/src/modules/galery/riverpod/galery_state.dart';
import 'package:painter_test_project/src/modules/painter/riverpod/painter_provider.dart';
import 'package:painter_test_project/src/core/riverpod/app_state_provider.dart';

// Тело кастомного эпп бара

class MainAppBar extends ConsumerStatefulWidget {
  const MainAppBar({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MainAppBarState();
}

class _MainAppBarState extends ConsumerState<MainAppBar> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    AppStateProvider state = ref.watch(appStateProvider);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        exitButton(theme, state),
        title(theme, state),
        rightChekButton(theme, state),
      ],
    );
  }

  Widget title(ThemeData theme, AppStateProvider state) {
    return Text(
      state == AppStateProvider.galery
          ? "Галерея"
          : state == AppStateProvider.painting
          ? "Новое изображение"
          : "Редактирование",
      style: theme.textTheme.displayLarge?.copyWith(fontSize: 17),
    );
  }

  Widget exitButton(ThemeData theme, AppStateProvider state) {
    return state == AppStateProvider.galery
        ? GestureDetector(
            onTap: () {
              AuthUseCase.signOut(context);
            },
            child: IconFromImage(
              asset: "assets/svg/exit.svg",
              type: TypeImage.svg,
              radius: 24,
            ),
          )
        : IconButton(
            onPressed: () {
              ref.read(painterProvider.notifier).canselPainter();
            },
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: theme.focusColor,
              size: 24,
            ),
          );
  }

  Widget rightChekButton(ThemeData theme, AppStateProvider state) {
    return state == AppStateProvider.galery
        ? GestureDetector(
            onTap: () {
              ref.read(appStateProvider.notifier).toPainting();
            },
            child: IconFromImage(
              asset: "assets/svg/roller.svg",
              type: TypeImage.svg,
              radius: 24,
            ),
          )
        : IconButton(
            onPressed: () async {
              await ref.read(galeryProvider.notifier).saveNewItem();
            },
            icon: Icon(Icons.check, color: theme.focusColor, size: 24),
          );
  }
}
