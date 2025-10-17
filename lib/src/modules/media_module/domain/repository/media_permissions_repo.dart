import 'package:permission_handler/permission_handler.dart';

class MediaPermissionsRepo {
 Future<bool> requestPhotoPermission() async {
    PermissionStatus status = await Permission.photos.status;
    if (status.isGranted) {
      return true;
    } else if (status.isDenied || status.isPermanentlyDenied) {
      status = await Permission.photos.request();
      if (status.isGranted) {
        return true;
      } else {
        await openAppSettings();
        return false;
      }
    }
    return false;
  }
}
