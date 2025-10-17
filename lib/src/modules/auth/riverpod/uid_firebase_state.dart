import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:painter_test_project/src/modules/auth/riverpod/user_data_state.dart';

// Состояние для отслеживания сессии пользователя с его токеном

final uidUserFirebase = StateNotifierProvider<AuthNotifier, String?>((ref) {
  return AuthNotifier(ref: ref);
});

class AuthNotifier extends StateNotifier<String?> {
  Ref ref;
  AuthNotifier({required this.ref})
    : super(FirebaseAuth.instance.currentUser?.uid) {
    FirebaseAuth.instance.authStateChanges().listen((User? user) async {
      _updateUid(user?.uid);
      ref.read(userDataProvider.notifier).initUser(user?.uid);
    });
  }
  void _updateUid(String? uid) {
    state = uid;
  }
}
