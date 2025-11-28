import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Mendapatkan User saat ini
  User? get currentUser => _auth.currentUser;

  // 1. REGISTER
  Future<UserModel?> signUp({
    required String email,
    required String password,
    required String name,
    required String role,
  }) async {
    try {
      // a. Buat akun di Firebase Auth
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = result.user;

      if (user != null) {
        // b. Simpan detail user & role ke Firestore
        UserModel newUser = UserModel(
          uid: user.uid,
          email: email,
          name: name,
          role: role,
        );
        
        await _firestore.collection('users').doc(user.uid).set(newUser.toMap());
        return newUser;
      }
    } catch (e) {
      throw e.toString(); // Lempar error ke UI
    }
    return null;
  }

  // 2. LOGIN
  Future<UserModel?> signIn({required String email, required String password}) async {
    try {
      // a. Login ke Firebase Auth
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // b. Ambil data role dari Firestore
      User? user = result.user;
      if (user != null) {
        DocumentSnapshot doc = await _firestore.collection('users').doc(user.uid).get();
        if (doc.exists) {
          return UserModel.fromMap(doc.data() as Map<String, dynamic>, user.uid);
        }
      }
    } catch (e) {
      throw e.toString();
    }
    return null;
  }

  // 3. LOGOUT
  Future<void> signOut() async {
    await _auth.signOut();
  }
}