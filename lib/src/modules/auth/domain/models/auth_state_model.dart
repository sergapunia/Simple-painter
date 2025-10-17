import 'package:painter_test_project/src/modules/auth/domain/data/type_auth_enum.dart';

// Модель для управления состоянием авторизации юзера
// Учитывает тип (вход/регистрация), текущюю ошибку (если есть) и состояние загрузки

class AuthState {
  final TypeAuth typeAuth;
  final String viewError;
  final bool isLoad;
  AuthState({
    required this.typeAuth,
    required this.viewError,
    required this.isLoad,
  });

  AuthState copyWith({
    TypeAuth? typeAuth,
    String? email,
    String? password,
    String? viewError,
    bool? isLoad,
  }) {
    return AuthState(
      isLoad: isLoad ?? this.isLoad,
      typeAuth: typeAuth ?? this.typeAuth,
      viewError: viewError ?? this.viewError,
    );
  }

  factory AuthState.empty() {
    return AuthState(isLoad: false, typeAuth: TypeAuth.login, viewError: "");
  }
}
