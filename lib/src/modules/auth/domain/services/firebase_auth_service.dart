import 'package:firebase_auth/firebase_auth.dart';


// Сервис для прямого взаимодействия с методами FirebaseAuth

class FirebaseAuthService {
  static final FirebaseAuthService shared = FirebaseAuthService._();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  FirebaseAuthService._();

  Future<UserCredential> signUpWithEmail({
    required String email,
    required String password,
  }) {
    return _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signOut() => _auth.signOut();
}
