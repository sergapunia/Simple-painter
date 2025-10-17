import "dart:io";
import "package:painter_test_project/src/modules/media_module/domain/repository/media_permissions_repo.dart";
import "package:image_picker/image_picker.dart";

// Репозиторий для работы с Image Picker

class PickerRepo {
  final ImagePicker _picker = ImagePicker();
  final MediaPermissionsRepo _permissionsRepo = MediaPermissionsRepo();
  Future<File?> pickImage() async {
    bool hasPermission = await _permissionsRepo.requestPhotoPermission();
    if (!hasPermission) {
      return null;
    }
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      return File(image.path);
    }
    return null;
  }
}
