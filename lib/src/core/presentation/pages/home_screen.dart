import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:painter_test_project/src/core/presentation/pages/main_app_bar.dart';
import 'package:painter_test_project/src/core/presentation/pages/main_body.dart';
import 'package:painter_test_project/src/core/presentation/widgets/scaffold_with_back.dart';
import 'package:painter_test_project/src/modules/notifications/domain/repository/notification_repo.dart';

// Главный домашний экран для отображения UI после авторизации

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
     NotificationService.requestNotificationPermissions();
  }
  @override
  Widget build(BuildContext context) {
    return ScaffoldWithBack(appBar: MainAppBar(), body: MainBody());
  }
}
