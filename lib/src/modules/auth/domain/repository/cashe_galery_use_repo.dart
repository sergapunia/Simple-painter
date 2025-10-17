import 'package:painter_test_project/src/core/domain/services/shared_service.dart';
import 'package:painter_test_project/src/modules/galery/domain/models/galery_item_model.dart';


// Кжширование элементов галереи в SharedPreferenses

class CasheGaleryRepo {
  List<GaleryItemModel> getAllItems() {
    return SharedService.getListMap(
      "galery",
    ).map((e) => GaleryItemModel.fromMap(e)).toList();
  }

  Future<void> saveListItems(List<GaleryItemModel> items) async {
    await SharedService.setListMap(
      "galery",
      items.map((e) => e.toMap()).toList(),
    );
  }

  Future<void> addItem(GaleryItemModel item) async {
    List<GaleryItemModel> old = getAllItems();
    old.add(item);
    await saveListItems(old);
  }

  Future<void> editItem(GaleryItemModel item) async {
    List<GaleryItemModel> old = getAllItems();
    for (GaleryItemModel i in old) {
      if (i.id == item.id) {
        old[old.indexOf(i)] = item;
        await saveListItems(old);
        return;
      }
    }
  }

  Future<void> removeItemWithId(String id) async {
    List<GaleryItemModel> old = getAllItems();
    for (GaleryItemModel i in old) {
      if (i.id == id) {
        old.remove(i);
        await saveListItems(old);
        return;
      }
    }
  }
}
