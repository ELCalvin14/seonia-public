import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final String role; // 'ALUMNO' o 'DOCENTE'
  final String name;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime? lastLogin;
  final bool isActive;

  UserModel({
    required this.uid,
    required this.email,
    required this.role,
    required this.name,
    this.photoUrl,
    required this.createdAt,
    this.lastLogin,
    this.isActive = true,
  });

  // ✅ Convertir a JSON (para Firestore)
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'role': role,
      'name': name,
      'photoUrl': photoUrl,
      'createdAt': createdAt.toIso8601String(),
      'lastLogin': lastLogin?.toIso8601String(),
      'isActive': isActive,
    };
  }

  // ✅ Crear desde JSON (de Firestore)
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      name: json['name'] as String,
      photoUrl: json['photoUrl'] as String?,
      createdAt: _parseDateTime(json['createdAt']),
      lastLogin: json['lastLogin'] != null
          ? _parseDateTime(json['lastLogin'])
          : null,
      isActive: json['isActive'] as bool? ?? true,
    );
  }

  // ✅ Crear desde Firestore Document
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    return UserModel.fromJson(doc.data() as Map<String, dynamic>);
  }

  // ✅ Convertir a Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'uid': uid,
      'email': email,
      'role': role,
      'name': name,
      'photoUrl': photoUrl,
      'createdAt': FieldValue.serverTimestamp(),
      'lastLogin': FieldValue.serverTimestamp(),
      'isActive': isActive,
    };
  }

  /// ✅ Helper: Convertir Timestamp o String a DateTime
  static DateTime _parseDateTime(dynamic value) {
    if (value == null) {
      return DateTime.now();
    }

    // Si es Timestamp de Firestore
    if (value is Timestamp) {
      return value.toDate();
    }

    // Si es String
    if (value is String) {
      return DateTime.parse(value);
    }

    // Por defecto
    return DateTime.now();
  }
}
