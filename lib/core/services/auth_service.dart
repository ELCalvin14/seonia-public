import 'package:firebase_auth/firebase_auth.dart';
import 'user_service.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future<bool> login({
    required String username,
    required String password,
    required String role,
  }) async {
    try {
      final result = await _firebaseAuth.signInWithEmailAndPassword(
        email: username,
        password: password,
      );
      print('✅ Login exitoso: ${result.user?.uid}');
      return true;
    } catch (e) {
      print('❌ Error login: $e');
      return false;
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    required String name,
    required String role,
  }) async {
    try {
      final result = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      print('✅ Registro exitoso: ${result.user?.uid}');
      return true;
    } catch (e) {
      print('❌ Error registro: $e');
      return false;
    }
  }

  Future<void> logout() async {
    await _firebaseAuth.signOut();
  }

  User? getCurrentUser() {
    return _firebaseAuth.currentUser;
  }

  Stream<User?> authStateChanges() {
    return _firebaseAuth.authStateChanges();
  }

  bool isAuthenticated() {
    return _firebaseAuth.currentUser != null;
  }

  String? getCurrentUserId() {
    return _firebaseAuth.currentUser?.uid;
  }
}
