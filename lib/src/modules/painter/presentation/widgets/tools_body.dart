import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/core/presentation/widgets/icon_svg.dart';
import 'package:painter_test_project/src/modules/painter/presentation/widgets/colors_button.dart';
import 'package:painter_test_project/src/modules/painter/riverpod/painter_provider.dart';

class ToolsBody extends ConsumerStatefulWidget {
  const ToolsBody({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ToolsBodyState();
}

class _ToolsBodyState extends ConsumerState<ToolsBody> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 24, horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: 12,
        children: [
          IconButton(
            onPressed: () {
              ref.read(painterProvider.notifier).removeCurrentEditingItem();
            },
            icon: Icon(
              Icons.delete_forever_rounded,
              color: Colors.red,
              size: 32,
            ),
          ),
          Spacer(),
          item("assets/svg/download.svg", () {
            ref.read(painterProvider.notifier).sharePaint();
          }),
          item("assets/svg/galery.svg", () {
            ref.read(painterProvider.notifier).setImageBack();
          }),
          item("assets/svg/edit.svg", () {
            ref.read(painterProvider.notifier).setIsCleaner(false);
          }),
          item("assets/svg/cleaner.svg", () {
            ref.read(painterProvider.notifier).setIsCleaner(true);
          }),
          ColorsPaintButton(),
        ],
      ),
    );
  }

  Widget item(String asset, Function onTap) {
    return GestureDetector(
      onTap: () {
        onTap();
      },
      child: Container(
        padding: EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(51),
          borderRadius: BorderRadius.circular(100),
        ),

        child: IconFromImage(asset: asset, type: TypeImage.svg),
      ),
    );
  }
}
