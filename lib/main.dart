import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart'; // PENTING: Untuk kIsWeb
import 'core/theme_app.dart';
import 'screens/auth/login_screen.dart';
import 'providers/auth_provider.dart';
import 'providers/medication_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  if (kIsWeb) {
    // --- SETUP KHUSUS WEB (CHROME) ---
    // Data ini diambil dari Screenshot yang kamu kirim
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyDF5SpEBqXR-SM3_4yu5UoKfTu0URo8clQ", 
        authDomain: "medicare-7559a.firebaseapp.com",
        projectId: "medicare-7559a",
        storageBucket: "medicare-7559a.firebasestorage.app",
        messagingSenderId: "1072979291330",
        appId: "1:1072979291330:web:3b9e21d4d22e5e7b641f5b",
      ),
    );
  } else {
    // --- SETUP KHUSUS ANDROID/IOS ---
    // Ini otomatis membaca file google-services.json yang sudah kita pasang
    await Firebase.initializeApp();
  }
  
  runApp(const MedicareApp());
}

class MedicareApp extends StatelessWidget {
  const MedicareApp({super.key});

  @override
  Widget build(BuildContext context) {
    // BUNGKUS DENGAN MULTIPROVIDER
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => MedicationProvider()),
        // Nanti MedicationProvider ditambahkan disini
      ],
      child: MaterialApp(
        title: 'Medicare',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const LoginScreen(),
      ),
    );
  }
}