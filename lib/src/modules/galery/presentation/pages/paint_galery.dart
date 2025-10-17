import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/modules/galery/domain/models/galery_item_model.dart';
import 'package:painter_test_project/src/modules/galery/presentation/widgets/item_galery.dart';
import 'package:painter_test_project/src/modules/galery/riverpod/galery_state.dart';
import 'package:painter_test_project/src/modules/galery/riverpod/loading_galery_provider.dart';

// Галерея. изображения подтягиваются с Firebase стримом

class PaintGalery extends ConsumerStatefulWidget {
  const PaintGalery({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PaintGaleryState();
}

class _PaintGaleryState extends ConsumerState<PaintGalery> {
  
  bool isLoading = false;
  void changeIsLoading(bool value) {
    if (mounted) {
      setState(() {
        isLoading = value;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    List<GaleryItemModel> state = ref.watch(galeryProvider);
     ref.listen(loadingItemGalery, (old, newData) {
      if (newData.isLoading == true && newData.itemLoading == null) {
        changeIsLoading(true);
      } else if (newData.isLoading == false || newData.itemLoading != null) {
        changeIsLoading(false);
      }
    });
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (isLoading) CircularProgressIndicator(color: Colors.white),
          Wrap(
            runAlignment: WrapAlignment.start,
            alignment: WrapAlignment.start,
            spacing: 16,
            runSpacing: 16,
            children: state.map((e) => ItemGalery(item: e)).toList(),
          ),
        ],
      ),
    );
  }
}
