import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/core/presentation/widgets/custom_button.dart';
import 'package:painter_test_project/src/modules/auth/domain/data/type_auth_enum.dart';
import 'package:painter_test_project/src/modules/auth/domain/models/auth_state_model.dart';
import 'package:painter_test_project/src/modules/auth/riverpod/auth_state.dart';

class ButtonsAuth extends ConsumerStatefulWidget {
  const ButtonsAuth({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ButtonsAuthState();
}

class _ButtonsAuthState extends ConsumerState<ButtonsAuth> {
  void auth() {
    ref.read(authStateProvider.notifier).authorizate(context: context);
  }

  void changeMethod() {
    ref.read(authStateProvider.notifier).changeAuthMethod();
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    AuthState state = ref.watch(authStateProvider);
    return state.isLoad
        ? Center(
            child: Padding(
              padding: EdgeInsetsGeometry.only(bottom: 20),
              child: CircularProgressIndicator(color: theme.focusColor),
            ),
          )
        : Column(
            children: [
              CustomButton(
                title: state.typeAuth == TypeAuth.login
                    ? "Войти"
                    : "Зарегистрироваться",
                onTap: () {
                  auth();
                },
              ),
              CustomButton(
                title: state.typeAuth == TypeAuth.login
                    ? "Регистрация"
                    : "Вход",
                onTap: () {
                  changeMethod();
                },
                color: theme.focusColor,
                margin: EdgeInsets.symmetric(vertical: 20),
                textColor: theme.scaffoldBackgroundColor,
              ),
            ],
          );
  }
}
