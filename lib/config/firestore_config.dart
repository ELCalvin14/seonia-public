import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreConfig {
  static void initialize() {
    final firestore = FirebaseFirestore.instance;

    // ✅ Habilitar persistencia offline (móvil)
    firestore.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );

    print('✅ Firestore configurado');
  }
}
