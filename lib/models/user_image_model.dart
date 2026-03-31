import 'package:cloud_firestore/cloud_firestore.dart';

class UserImageModel {
  final String? id;
  final String url;
  final DateTime createdAt;
  final String fileName;

  UserImageModel({
    this.id,
    required this.url,
    required this.createdAt,
    required this.fileName,
  });

  factory UserImageModel.fromMap(Map<String, dynamic> data, String documentId) {
    return UserImageModel(
      id: documentId,
      url: data['url'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      fileName: data['fileName'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'url': url,
      'createdAt': Timestamp.fromDate(createdAt),
      'fileName': fileName,
    };
  }
}
