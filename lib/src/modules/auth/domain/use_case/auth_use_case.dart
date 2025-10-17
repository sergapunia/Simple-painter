import 'package:flutter/material.dart';
import 'package:painter_test_project/src/core/routes/go_routes.dart';
import 'package:painter_test_project/src/modules/auth/domain/repository/atuh_repo.dart';
import 'package:painter_test_project/src/modules/auth/domain/use_case/validate_use_case.dart';

// Use Case с методами авторизации пользователя.
// Используют репозиторий с методами авторизации и методы валидации ошибок

class AuthUseCase {
  static final AuthRepo _repo = AuthRepo();

  static Future<String> login({
    required String email,
    required String password,
  }) async {
    String localValidate = ValidateUseCase.localValidateLogin(email, password);
    if (localValidate != AuthRepo.succesfulString) {
      return localValidate;
    }
    return ValidateUseCase.validateCodeErrors(
      await _repo.loginUser(email, password),
    );
  }

  static Future<String> register({
    required String email,
    required String password,
    required String confirmPassword,
    required String name,
  }) async {
    String localValidate = ValidateUseCase.localValidateRegister(
      email,
      password,
      confirmPassword,
      name,
    );
    if (localValidate != AuthRepo.succesfulString) {
      return localValidate;
    }

    return ValidateUseCase.validateCodeErrors(
      await _repo.registerUser(email, password, name),
    );
  }

  static Future<void> signOut(BuildContext context) async {
    await _repo.signOut();
    if (context.mounted) {
      RoutesMain.toAuth(context);
    }
  }
}
