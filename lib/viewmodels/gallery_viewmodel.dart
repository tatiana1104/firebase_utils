import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_image_model.dart'; //Modelos
import '../services/firestore_service.dart';
import '../services/storage_service.dart';

class GalleryViewmodel extends ChangeNotifier {
  final FirestoreService _firestore = FirestoreService();
  final StorageService _storage = StorageService();
  final bool _isUploading = false;

  bool get isUploading => _isUploading;

  String get userId => FirebaseAuth.instance.currentUser?.uid ?? '';

  //Stream que va a consumir la UI mediante Streambuilder
  Stream<List<UserImageModel>> get imageStream =>
      _firestore.getGalleryStream(userId);

  //TODO: hacer CRUD
}
