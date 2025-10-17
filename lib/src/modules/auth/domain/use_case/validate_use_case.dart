import 'package:painter_test_project/src/modules/auth/domain/repository/atuh_repo.dart';

// Use кейсы для валидации ошибок при авторизации

class ValidateUseCase {
  static String localValidateRegister(
    String email,
    String password,
    String confirmPassword,
    String name,
  ) {
    String validatePassword = _validatePasswords(password, confirmPassword);
    bool validateIsEmpty = _chekEmptyFields([
      email,
      password,
      name,
      confirmPassword,
    ]);

    if (!validateIsEmpty) {
      return "Поля не могут быть пустыми";
    } else if (validatePassword != AuthRepo.succesfulString) {
      return validatePassword;
    } else {
      return AuthRepo.succesfulString;
    }
  }

  static String localValidateLogin(String email, String password) {
    if (!_chekEmptyFields([email, password])) {
      return "Поля не могут быть пустыми";
    } else {
      return AuthRepo.succesfulString;
    }
  }

  static String validateCodeErrors(String error) {
    switch (error) {
      case "email-already-in-use":
        return "E-mail уже зарегестрирован";
      case "invalid-credential":
        return "Неверный логин пароль";
      case "wrong-password":
        return "Неверный пароль";
      case "weak-password":
        return "Слабый пароль";
      case "missing-email":
        return "Введите e-mail";
      case "user-not-found":
        return "Пользователь не найден";
      case "invalid-email":
        return "Неверный формат e-mail";
      default:
        return error;
    }
  }

  static String _validatePasswords(String password, String confirmPassword) {
    if (password.length < 8) {
      return "Слишком короткий пароль";
    } else if (password != confirmPassword) {
      return "Пароли не совпадают";
    } else {
      return AuthRepo.succesfulString;
    }
  }

  static bool _chekEmptyFields(List<String> fields) {
    for (String i in fields) {
      if (i.isEmpty) {
        return false;
      }
    }
    return true;
  }
}
