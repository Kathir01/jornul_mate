import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

class AppImagePicker {
  static Future<String?> pickAndSaveImageLocally() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage == null) return null;
    final appDir = await getApplicationDocumentsDirectory();
    final fileName = path.basename(pickedImage.path);
    final savedImage = await File(
      pickedImage.path,
    ).copy('${appDir.path}/$fileName');
    return savedImage.path;
  }
}
