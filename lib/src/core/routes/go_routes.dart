import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RoutesMain {
  static final String auth = "/auth";
  static final String home = "/home";
  static void toAuth(BuildContext context) {
    _toGo(context, auth);
  }

  static void toHome(BuildContext context) {
    _toGo(context, home);
  }
}

void _toGo(BuildContext context, String path) {
  if (context.mounted) {
    context.go(path);
  }
}

void _toPush(BuildContext context, String path) {
  if (context.mounted) {
    context.push(path);
  }
}
