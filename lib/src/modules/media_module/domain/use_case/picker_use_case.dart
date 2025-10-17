import 'dart:io';
import 'package:painter_test_project/src/modules/media_module/domain/repository/picker_repo.dart';

class PickerUseCase {
  static final PickerRepo _repo = PickerRepo();
  static Future<File?> pickImageFromGalery() async {
    return await _repo.pickImage();
  }
}
