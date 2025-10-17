import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:painter_test_project/src/modules/auth/domain/models/user_model.dart';
import 'package:painter_test_project/src/modules/auth/domain/repository/database_users_repo.dart';


// Состояние для отслеживания данных пользователя (так и не пригодилось)

final userDataProvider = StateNotifierProvider<UserDataNotifier, UserModel?>(
  (ref) => UserDataNotifier(ref: ref),
);

class UserDataNotifier extends StateNotifier<UserModel?> {
  final DatabaseUsersRepo _repoDatabase = DatabaseUsersRepo();
  Ref ref;
  UserDataNotifier({required this.ref}) : super(null);
  void initUser(String? id) async {
    if (id != null) {
      state = await _repoDatabase.userExist(id);
    }
  }
}
