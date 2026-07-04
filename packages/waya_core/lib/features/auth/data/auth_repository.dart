import 'package:firebase_auth/firebase_auth.dart';
import '../domain/user_entity.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<WayaUser?> get authStateChanges => _auth.authStateChanges().map((user) {
        if (user == null) return null;
        return WayaUser(
          id: user.uid,
          email: user.email ?? '',
          role: 'unknown', // Role would typically be fetched from Firestore
        );
      });

  Future<void> signOut() => _auth.signOut();
}
