import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:painter_test_project/src/modules/auth/domain/data/derivtories_names.dart';
import 'package:painter_test_project/src/modules/auth/domain/models/user_model.dart';

class DatabaseUsersRepo {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<UserModel> setNewUserToDatabase(
    String email,
    String id,
    String name,
  ) async {
    UserModel user = UserModel(
      name: name,
      email: email,
      createDate: DateTime.now().millisecondsSinceEpoch,
    );
    UserModel? isExistUser = await userExist(id);
    if (isExistUser == null) {
      await firestore
          .collection(AuthDerictories.collectionUsers)
          .doc(id)
          .set(user.toMap());
      return user;
    }
    return isExistUser;
  }

  Future<UserModel?> userExist(String docId) async {
    final docRef = firestore
        .collection(AuthDerictories.collectionUsers)
        .doc(docId);
    final docSnapshot = await docRef.get();
    if (docSnapshot.exists) {
      return UserModel.fromMap(docSnapshot.data() as Map<String, dynamic>);
    }
    return null;
  }

  Future<UserModel> updateUser(String id, UserModel newUser) async {
    await firestore
        .collection(AuthDerictories.collectionUsers)
        .doc(id)
        .set(newUser.toMap());
    return newUser;
  }

  Future<bool> deleteUser(String id, String email, String password) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        log("Ошибка: Пользователь не найден. Возможно, нужно войти в систему.");
        return false;
      }
      final credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      await user.reauthenticateWithCredential(credential);
      await user.delete();
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      await firestore
          .collection(AuthDerictories.collectionUsers)
          .doc(id)
          .delete();
      log("Аккаунт успешно удален.");
      return true;
    } catch (e) {
      log("Error delete user: $e");
      return false;
    }
  }
}
