import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/core/presentation/widgets/input_widget.dart';
import 'package:painter_test_project/src/core/presentation/widgets/scaffold_with_back.dart';
import 'package:painter_test_project/src/core/presentation/widgets/text_pixel.dart';
import 'package:painter_test_project/src/modules/auth/domain/data/type_auth_enum.dart';
import 'package:painter_test_project/src/modules/auth/domain/use_case/auth_controllers.dart';
import 'package:painter_test_project/src/modules/auth/presentation/widgets/buttons_auth.dart';
import 'package:painter_test_project/src/modules/auth/presentation/widgets/error_auth_widget.dart';
import 'package:painter_test_project/src/modules/auth/riverpod/auth_state.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  @override
  void initState() {
    AuthControllers.init();
    super.initState();
  }

  bool isLogin = true;
  void changeIsLogin(TypeAuth type) {
    if (mounted) {
      setState(() {
        isLogin = type == TypeAuth.login;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authStateProvider, (old, newData) {
      if (old?.typeAuth != newData.typeAuth) {
        changeIsLogin(newData.typeAuth);
      }
    });
    return ScaffoldWithBack(
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Padding(
              padding: EdgeInsetsGeometry.only(bottom: 20),
              child: GradientStrokeShadowText(
                text: isLogin ? "Вход" : "Регистрация",
              ),
            ),
            nameField(),
            emailField(),
            passwordField(),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: 20),
              child: ErrorAuthWidget(),
            ),
            Spacer(),
            ButtonsAuth(),
          ],
        ),
      ),
    );
  }

  Widget emailField() {
    return InputWidget(
      controller: AuthControllers.emailController,
      hint: "Введите электронную почту",
      lable: "e-mail",
      margin: EdgeInsets.only(bottom: 20),
    );
  }

  Widget passwordField() {
    return Column(
      children: [
        InputWidget(
          controller: AuthControllers.passwordController,
          hint: isLogin ? "Введите пароль" : "8-16 символов",
          lable: isLogin ? "Подтверждение пароля" : "Пароль",
          obscure: true,
          maxLength: 16,
        ),
        if (!isLogin)
          Padding(
            padding: EdgeInsetsGeometry.only(top: 20),
            child: InputWidget(
              controller: AuthControllers.confirmPasswordController,
              hint: "8-16 символов",
              lable: "Подтверждение пароля",
              obscure: true,
              maxLength: 16,
            ),
          ),
      ],
    );
  }

  Widget nameField() {
    return isLogin
        ? SizedBox.shrink()
        : InputWidget(
            controller: AuthControllers.nameController,
            hint: "Введите ваше имя",
            lable: "Имя",
            margin: EdgeInsets.only(bottom: 20),
          );
  }
}
