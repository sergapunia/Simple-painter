import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:painter_test_project/src/core/domain/services/shared_service.dart';

final themeProvider = StateNotifierProvider((ref) => ThemeNotifier());

class ThemeNotifier extends StateNotifier<ThemeData> {
  ThemeNotifier() : super(darkTheme);
  bool get isDark => state == darkTheme;
  void init(BuildContext context) {
    bool? isDark = SharedService.pref.getBool(SharedService.themeIsDarkKey);
    if (isDark == null) {
      final Brightness platformBrightness = MediaQuery.of(
        context,
      ).platformBrightness;
      isDark = platformBrightness == Brightness.dark;
    }
    state = isDark ? darkTheme : lightTheme;
  }

  void changeTheme() async {
    await SharedService.pref.setBool(SharedService.themeIsDarkKey, !isDark);
    state = !isDark ? darkTheme : lightTheme;
  }
}

ThemeData darkTheme = ThemeData(
  scaffoldBackgroundColor: Colors.black,
  cardColor: Color.fromARGB(60, 96, 108, 121),
  hoverColor: const Color.fromARGB(255, 135, 133, 143),
  splashColor: Colors.black,
  hintColor: const Color.fromARGB(255, 117, 117, 117),
  canvasColor: const Color.fromARGB(255, 117, 117, 117),
  focusColor: Colors.white,
  primaryColor: const Color.fromARGB(255, 41, 112, 170),
  dialogBackgroundColor: const Color.fromARGB(255, 41, 41, 41),
  //reader
  dividerColor: Colors.orange.withAlpha(200),
  disabledColor: Colors.white.withAlpha(130),
  //
  textTheme: TextTheme(
    displayLarge: TextStyle(
      color: Colors.white,
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
  ),
);


ThemeData lightTheme = ThemeData(
  scaffoldBackgroundColor: const Color.fromARGB(255, 234, 234, 234),
  dialogBackgroundColor: const Color.fromARGB(255, 190, 190, 190),

  cardColor: Color.fromARGB(55, 129, 145, 160),
  hoverColor: const Color.fromARGB(255, 127, 130, 132),
  focusColor: Colors.black,
  canvasColor: const Color.fromARGB(255, 181, 181, 181),
  hintColor: const Color.fromARGB(255, 117, 117, 117),
  splashColor: Colors.white,
  primaryColor: const Color.fromARGB(255, 63, 144, 211),
  //reader
  dividerColor: Colors.redAccent.withAlpha(210),
  disabledColor: Colors.black.withAlpha(140),
  //
  textTheme: TextTheme(
    displayLarge: TextStyle(
      color: const Color.fromARGB(255, 24, 24, 24),
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
  ),
);
