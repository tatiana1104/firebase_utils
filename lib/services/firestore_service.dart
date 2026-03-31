import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_image_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference _userGallery(String userId) {
    return _db.collection('users').doc(userId).collection('gallery');
  }

  Stream<List<UserImageModel>> getGalleryStream(String userId) {
    return _userGallery(userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => UserImageModel.fromMap(
                  doc.data() as Map<String, dynamic>,
                  doc.id,
                ),
              )
              .toList(),
        );
  }
}
