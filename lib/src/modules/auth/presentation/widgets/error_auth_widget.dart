import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/modules/auth/domain/models/auth_state_model.dart';
import 'package:painter_test_project/src/modules/auth/riverpod/auth_state.dart';

class ErrorAuthWidget extends ConsumerStatefulWidget {
  const ErrorAuthWidget({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ErrorAuthWidgetState();
}

class _ErrorAuthWidgetState extends ConsumerState<ErrorAuthWidget> {
  @override
  Widget build(BuildContext context) {
    AuthState state = ref.watch(authStateProvider);
    return state.viewError.isEmpty
        ? SizedBox.shrink()
        : Center(
            child: Text(
              state.viewError,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.red,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
  }
}
