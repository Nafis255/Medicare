import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import Firebase Auth Langsung
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  
  UserModel? _user;
  bool _isLoading = false;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;

  // --- PERBAIKAN DIMULAI DARI SINI ---
  // Constructor: Dijalankan otomatis saat Provider dibuat
  AuthProvider() {
    _checkCurrentUser();
  }

  // Fungsi untuk cek apakah user sudah login sebelumnya (Persistence)
  Future<void> _checkCurrentUser() async {
    final User? firebaseUser = FirebaseAuth.instance.currentUser;
    if (firebaseUser != null) {
      // Jika ada session login tersimpan, set _user manual sementara
      // agar UID tidak null saat dipanggil di List Obat
      _user = UserModel(
        uid: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        name: 'User', // Nama sementara sampai data asli diambil
        role: 'Pasien', // Default sementara
      );
      notifyListeners();
      
      // (Opsional) Ambil data lengkap dari Firestore user kalau perlu nama asli
    }
  }
  // --- PERBAIKAN SELESAI ---

  // Fungsi Register (Tetap sama)
  Future<bool> register({
    required String email,
    required String password,
    required String name,
    required String role,
    required BuildContext context,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      _user = await _authService.signUp(
        email: email,
        password: password,
        name: name,
        role: role,
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
      return false;
    }
  }

  // Fungsi Login (Tetap sama)
  Future<bool> login({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      _user = await _authService.signIn(email: email, password: password);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      String message = e.toString();
      if (message.contains("user-not-found")) message = "Email tidak ditemukan.";
      if (message.contains("wrong-password")) message = "Password salah.";
      
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
      return false;
    }
  }

  // Fungsi Logout
  Future<void> logout() async {
    await _authService.signOut();
    _user = null;
    notifyListeners();
  }
}