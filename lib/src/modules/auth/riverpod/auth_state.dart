import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:painter_test_project/src/core/routes/go_routes.dart';
import 'package:painter_test_project/src/modules/auth/domain/data/type_auth_enum.dart';
import 'package:painter_test_project/src/modules/auth/domain/models/auth_state_model.dart';
import 'package:painter_test_project/src/modules/auth/domain/repository/atuh_repo.dart';
import 'package:painter_test_project/src/modules/auth/domain/use_case/auth_controllers.dart';
import 'package:painter_test_project/src/modules/auth/domain/use_case/auth_use_case.dart';

// Состояние авторизации, с которым взаимодействует UI
// Позволяет вызывать методы авторизации а так же управлять UI при помощи модели состояния.

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(ref: ref),
);

class AuthNotifier extends StateNotifier<AuthState> {
  Ref ref;
  AuthNotifier({required this.ref}) : super(AuthState.empty());

  Future<void> authorizate({required BuildContext context}) async {
    String email = AuthControllers.emailController.text;
    String password = AuthControllers.passwordController.text;
    String confirmPassword = AuthControllers.confirmPasswordController.text;
    String name = AuthControllers.nameController.text;

    state = state.copyWith(isLoad: true);
    bool result = false;
    if (state.typeAuth == TypeAuth.login) {
      result = await _login(email: email, password: password);
    } else {
      result = await _register(
        email: email,
        password: password,
        confirmPassword: confirmPassword,
        name: name,
      );
    }
    state = state.copyWith(isLoad: false);
    if (result && context.mounted) {
      RoutesMain.toHome(context);
      clearState();
    }
  }

  Future<bool> _login({required String email, required String password}) async {
    String result = await AuthUseCase.login(email: email, password: password);
    if (result != AuthRepo.succesfulString) {
      _setViewError(error: result);
      return false;
    } else {
      return true;
    }
  }

  Future<bool> _register({
    required String password,
    required String email,
    required String name,
    required String confirmPassword,
  }) async {
    String result = await AuthUseCase.register(
      email: email,
      password: password,
      confirmPassword: confirmPassword,
      name: name,
    );
    if (result != AuthRepo.succesfulString) {
      _setViewError(error: result);
      return false;
    } else {
      return true;
    }
  }

  void clearState() {
    AuthControllers.clearControllers();
    state = AuthState.empty();
  }

  void changeAuthMethod() {
    TypeAuth newState = state.typeAuth == TypeAuth.login
        ? TypeAuth.register
        : TypeAuth.login;
    AuthControllers.clearControllers();
    state = AuthState.empty().copyWith(typeAuth: newState);
  }

  void _setViewError({required String error}) {
    state = state.copyWith(viewError: error);
  }
}
