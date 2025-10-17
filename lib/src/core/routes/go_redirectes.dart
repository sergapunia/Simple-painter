import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:painter_test_project/src/modules/auth/riverpod/uid_firebase_state.dart';
import 'package:painter_test_project/src/core/routes/go_routes.dart';

class GoRedirectes {
  static FutureOr<String?> redirect(BuildContext context, GoRouterState state) {
    log("NAVIGATOR PATH: ${state.matchedLocation}");
    ProviderContainer container = ProviderScope.containerOf(context);
    String? authRed = _authRedirect(container, state);
    if(authRed!=null){
      return authRed;
    }
    return null;
  }

  static String? _authRedirect(
    ProviderContainer container,
    GoRouterState state,
  ) {
    final isUser = container.read(uidUserFirebase);
    final isAuthScreen = state.matchedLocation == RoutesMain.auth;
    if (!isAuthScreen && isUser == null) {
      return RoutesMain.auth;
    } else if (isAuthScreen && isUser != null) {
      return RoutesMain.home;
    }
    return null;
  }
}
