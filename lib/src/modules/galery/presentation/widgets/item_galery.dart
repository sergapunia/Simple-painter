import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/core/domain/services/file_bytes_converter_service.dart';
import 'package:painter_test_project/src/modules/galery/domain/models/galery_item_model.dart';
import 'package:painter_test_project/src/modules/galery/presentation/widgets/preview_drawing_painter.dart';
import 'package:painter_test_project/src/modules/galery/riverpod/loading_galery_provider.dart';
import 'package:painter_test_project/src/core/riverpod/app_state_provider.dart';

// UI контейнер объекта изображения в галерее

class ItemGalery extends ConsumerStatefulWidget {
  const ItemGalery({super.key, required this.item});
  final GaleryItemModel item;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ItemGaleryState();
}

class _ItemGaleryState extends ConsumerState<ItemGalery> {
  @override
  void initState() {
    super.initState();
    initImage();
  }

  File? image;
  bool isLoading = false;
  void initImage() async {
    if (widget.item.image != null) {
      image = await FileBytesConverterService.loadFileFromBytesChanks(
        widget.item.image,
      );
      if (mounted) {
        setState(() {});
      }
    }
  }

  void changeIsLoading(bool value) {
    if (mounted) {
      setState(() {
        isLoading = value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width / 2.2;
    ref.listen(loadingItemGalery, (old, newData) {
      if (newData.itemLoading == widget.item.id) {
        changeIsLoading(true);
      } else if (isLoading == true && newData.itemLoading != widget.item.id) {
        changeIsLoading(false);
      }
    });
    return GestureDetector(
      onTap: () {
        if (!isLoading) {
          ref.read(appStateProvider.notifier).toEditing(widget.item, image);
        }
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: isLoading
            ? Center(child: CircularProgressIndicator(color: Colors.black))
            : ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(20),
                child: CustomPaint(
                  foregroundPainter: PreviewDrawingPainter(
                    widget.item.points,
                    image == null,
                    widget.item.originalSize ?? Size(size, size),
                  ),
                  child: image == null
                      ? SizedBox.shrink()
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.file(image!, fit: BoxFit.cover),
                        ),
                ),
              ),
      ),
    );
  }
}
