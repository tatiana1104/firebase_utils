import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_image_model.dart'; //Modelos
import '../services/firestore_service.dart';
import '../services/storage_service.dart';

class GalleryViewmodel extends ChangeNotifier {
  final FirestoreService _firestore = FirestoreService();
  final StorageService _storage = StorageService();
  bool _isUploading = false;

  bool get isUploading => _isUploading;

  String get userId => FirebaseAuth.instance.currentUser?.uid ?? '';

  //Stream que va a consumir la UI mediante Streambuilder
  Stream<List<UserImageModel>> get imageStream =>
      _firestore.getGalleryStream(userId);

  Future<void> upLoadNewImage() async {
    try{
      final File? file = await _storage.pickImage();
      if (file == null) return;
      _setLoading(true);
      final upLoadData = await _storage.uploadFile(userId, file);
      final newImage = UserImageModel(
        url: upLoadData['url']!,
        fileName: upLoadData['fileName']!,
        createdAt: DateTime.now(),
      );

      await _firestore.saveImageRecord(userId, newImage);
    } catch (e) {
      debugPrint('Error en el flujo de subida: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteImage(UserImageModel image) async {
    if (image.id == null) return;
    try{
      await _storage.deleteFile(userId, image.fileName);
      await _firestore.deleteImageRecord(userId, image.id!);

    } catch (e) {
      debugPrint('Error al eliminar la imagen: $e');
    } 
  }

  void _setLoading(bool value) {
    _isUploading = value;
    notifyListeners();
  }
}
