import 'package:firebase_auth/firebase_auth.dart';
import 'package:painter_test_project/src/modules/auth/domain/repository/database_users_repo.dart';
import 'package:painter_test_project/src/modules/auth/domain/services/firebase_auth_service.dart';

// Репозиторий с методами авторизации юзера, выдающими либо код ошибки из FirebaseAuth , либо условное обозначение успешного запроса в виде строки "ок"

class AuthRepo {
  static String succesfulString = "ok";
  final DatabaseUsersRepo _databaseRepo = DatabaseUsersRepo();

  Future<String> registerUser(
    String email,
    String password,
    String name,
  ) async {
    try {
      UserCredential cred = await FirebaseAuthService.shared.signUpWithEmail(
        email: email,
        password: password,
      );
      if (cred.user != null) {
        await _databaseRepo.setNewUserToDatabase(
          cred.user?.email ?? "",
          cred.user?.uid ?? "",
          name,
        );
      }
      return succesfulString;
    } on FirebaseAuthException catch (e) {
      return e.code;
    }
  }

  Future<String> loginUser(String email, String password) async {
    try {
      UserCredential cred = await FirebaseAuthService.shared.signInWithEmail(
        email: email,
        password: password,
      );
      if (cred.user != null) {
        await _databaseRepo.setNewUserToDatabase(
          cred.user!.email!,
          cred.user!.uid,
          "unnamed",
        );
      }
      return succesfulString;
    } on FirebaseAuthException catch (e) {
      return e.code;
    }
  }

  Future<void> signOut() async {
    await FirebaseAuthService.shared.signOut();
  }
}
