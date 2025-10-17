import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:painter_test_project/src/modules/auth/domain/data/derivtories_names.dart';
import 'package:painter_test_project/src/modules/galery/data/galery_directoryes.dart';
import 'package:painter_test_project/src/modules/galery/domain/models/galery_item_model.dart';

// Репозиторий с методами для взаимодействия базы данных галереи с изображениями

class FirebaseGaleryRepo {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Stream<List<GaleryItemModel>> getAllItemsForUserStream(String userId) {
    return _getColectionReferense(userId).snapshots().map(
      (snap) => snap.docs
          .map((e) => GaleryItemModel.fromMap(e.data() as Map<String, dynamic>))
          .toList(),
    );
  }

  Future<void> addNewGaleryItem(GaleryItemModel item) async {
    await _getColectionReferense(item.userId).doc(item.id).set(item.toMap());
  }

  Future<void> remuveItemFromGalery(String userId, String itemId) async {
    await _getColectionReferense(userId).doc(itemId).delete();
  }

  Future<void> editItemGalery(GaleryItemModel item) async {
    await _getColectionReferense(item.userId)
        .doc(item.id)
        .update(
          item
              .copyWith(updatedAt: DateTime.now().millisecondsSinceEpoch)
              .toMap(),
        );
  }

  CollectionReference _getColectionReferense(String userId) {
    return firestore
        .collection(AuthDerictories.collectionUsers)
        .doc(userId)
        .collection(GaleryDirectoryes.galeryCollection);
  }
}
