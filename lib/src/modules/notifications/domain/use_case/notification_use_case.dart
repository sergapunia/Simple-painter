import 'package:painter_test_project/src/modules/notifications/domain/repository/notification_repo.dart';

class NotifUseCase {
  static Future<void> sendNotification() async {
    await _createImmediateNotification(
      title: "Изображение сохранено!",
      description: "",
    );
  }

  static Future<void> _createImmediateNotification({
    required String title,
    String description = "",
    String? customId,
  }) async {
    bool permissionsGranted =
        await NotificationService.requestNotificationPermissions();
    if (!permissionsGranted) {
      return;
    }

    await NotificationService.showImmediateNotification(
      id: customId?.hashCode ?? DateTime.now().millisecondsSinceEpoch.hashCode,
      title: title,
      body: description,
      payload: customId ?? DateTime.now().millisecondsSinceEpoch.toString(),
    );
  }
}
