import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _picker = ImagePicker();

  Future<File?> pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
    );

    return image != null ? File(image.path) : null;
  }

  Future<Map<String, String>> uploadFile(String userId, File file) async {
    String fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
    Reference ref = _storage.ref().child('users/$userId/gallery/$fileName');

    UploadTask task = ref.putFile(
      file,
      SettableMetadata(contentType: 'image/jpeg'),
    );
    TaskSnapshot snapshot = await task;
    String downloadUrl = await snapshot.ref.getDownloadURL();
    return {'url': downloadUrl, 'fileName': fileName};
  }

  Future<void> deleteFile(String userId, String fileName) async {
    await _storage.ref().child('users/$userId/gallery/$fileName').delete();
  }
}
