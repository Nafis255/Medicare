import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Import Provider
import '../../core/theme_app.dart';
import '../../widgets/custom_textfield.dart';
import '../../screens/auth/register_screen.dart';
import '../home/home_screen.dart';
import '../home/family_home_screen.dart';
import '../../providers/auth_provider.dart'; // Import AuthProvider

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // 1. Controller Input
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  // Variabel UI saja (Navigasi asli akan cek database)
  String _selectedRoleDisplay = 'Pasien'; 

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 2. Panggil Provider
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              // Logo
              Center(
                child: Container(
                  height: 80, width: 80,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.monitor_heart, size: 40, color: Colors.white),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Medicare', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Pengingat Obat untuk Kesehatan Anda', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 40),

              // --- PILIHAN ROLE (UI KARTU BIRU) ---
              const Text("Saya Adalah:", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildRoleCard(
                    label: 'Pasien', icon: Icons.person_outline,
                    isSelected: _selectedRoleDisplay == 'Pasien', 
                    color: AppTheme.primaryColor,
                    onTap: () => setState(() => _selectedRoleDisplay = 'Pasien'),
                  )),
                  const SizedBox(width: 16),
                  Expanded(child: _buildRoleCard(
                    label: 'Keluarga', icon: Icons.people_outline,
                    isSelected: _selectedRoleDisplay == 'Keluarga', 
                    color: AppTheme.primaryColor,
                    onTap: () => setState(() => _selectedRoleDisplay = 'Keluarga'),
                  )),
                ],
              ),
              // ------------------------------------

              const SizedBox(height: 32),
              // Form Input
              CustomTextField(
                label: 'Email', hint: 'masukkan@email.com', icon: Icons.email_outlined,
                controller: _emailController,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: 'Password', hint: 'Masukkan password', isPassword: true, icon: Icons.lock_outline,
                controller: _passwordController,
              ),
              const SizedBox(height: 32),

              // 3. Tombol Login (Connect ke Firebase)
              ElevatedButton(
                onPressed: authProvider.isLoading ? null : () async {
                  if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Email dan Password harus diisi")));
                    return;
                  }

                  // Panggil Login di Provider
                  bool success = await authProvider.login(
                    email: _emailController.text.trim(),
                    password: _passwordController.text.trim(),
                    context: context,
                  );

                  if (success && context.mounted) {
                    // Logic Cerdas: Cek Role Asli di Database
                    final userRole = authProvider.user?.role;
                    
                    if (userRole == 'Keluarga') {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const FamilyHomeScreen()));
                    } else {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
                    }
                  }
                },
                child: authProvider.isLoading 
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Masuk Sekarang'), SizedBox(width: 8), Icon(Icons.arrow_forward, size: 20)]),
              ),
              
              const SizedBox(height: 16),
              
              OutlinedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen()));
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: Color(0xFFE5E7EB)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Daftar Akun Baru', style: TextStyle(color: Colors.black87)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard({required String label, required IconData icon, required bool isSelected, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.05) : Colors.white,
          border: Border.all(color: isSelected ? color : Colors.grey.shade300, width: isSelected ? 2 : 1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(children: [Icon(icon, size: 32, color: isSelected ? color : Colors.grey), const SizedBox(height: 8), Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isSelected ? color : Colors.grey))]),
      ),
    );
  }
}