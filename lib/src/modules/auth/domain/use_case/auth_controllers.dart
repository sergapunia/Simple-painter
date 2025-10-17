import 'package:flutter/material.dart';

class AuthControllers {
  static late TextEditingController emailController;
  static late TextEditingController passwordController;
  static late TextEditingController nameController;
  static late TextEditingController confirmPasswordController;

  static void init(){
    emailController = TextEditingController();
    passwordController = TextEditingController();
    nameController = TextEditingController();
    confirmPasswordController =
      TextEditingController();
  }

  static void dispose(){
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    confirmPasswordController.dispose();
  }

  static void clearControllers() {
    emailController.clear();
    passwordController.clear();
    nameController.clear();
    confirmPasswordController.clear();
  }
}
