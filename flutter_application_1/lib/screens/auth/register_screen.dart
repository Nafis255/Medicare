import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Import Provider
import '../../core/theme_app.dart';
import '../../widgets/custom_textfield.dart';
import '../../providers/auth_provider.dart'; // Import AuthProvider

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // 1. Controller Input
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  
  String _selectedRole = 'Pasien'; // Default Role

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 2. Panggil Provider
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Bergabung dengan Medicare", style: TextStyle(fontSize: 16)),
        backgroundColor: AppTheme.secondaryColor, // Warna Hijau
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Input Nama
            CustomTextField(
              label: 'Nama Lengkap',
              hint: 'Contoh: Budi Santoso',
              icon: Icons.person_outline,
              controller: _nameController,
            ),
            const SizedBox(height: 24),

            // --- PILIHAN ROLE (UI KARTU HIJAU) ---
            Text(
              'Daftar Sebagai',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildRoleCard(
                    label: 'Pasien',
                    isSelected: _selectedRole == 'Pasien',
                    onTap: () => setState(() => _selectedRole = 'Pasien'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildRoleCard(
                    label: 'Keluarga',
                    isSelected: _selectedRole == 'Keluarga',
                    onTap: () => setState(() => _selectedRole = 'Keluarga'),
                  ),
                ),
              ],
            ),
            // -------------------------------------

            const SizedBox(height: 24),
            CustomTextField(
              label: 'Email',
              hint: 'nama@email.com',
              icon: Icons.email_outlined,
              controller: _emailController,
            ),
            const SizedBox(height: 24),
            CustomTextField(
              label: 'Buat Kata Sandi',
              hint: 'Min. 6 karakter',
              isPassword: true,
              icon: Icons.lock_outline,
              controller: _passwordController,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Konfirmasi Kata Sandi',
              hint: 'Ketik ulang password',
              isPassword: true,
              icon: Icons.lock_outline,
              controller: _confirmPasswordController,
            ),
            const SizedBox(height: 40),

            // 3. Tombol Daftar (Connect ke Firebase)
            ElevatedButton(
              onPressed: authProvider.isLoading ? null : () async {
                // Validasi Input
                if (_nameController.text.isEmpty || 
                    _emailController.text.isEmpty || 
                    _passwordController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Semua kolom harus diisi")));
                  return;
                }
                if (_passwordController.text != _confirmPasswordController.text) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Password konfirmasi tidak sama")));
                  return;
                }

                // Panggil Provider Register
                bool success = await authProvider.register(
                  email: _emailController.text.trim(),
                  password: _passwordController.text.trim(),
                  name: _nameController.text.trim(),
                  role: _selectedRole,
                  context: context,
                );

                if (success && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Akun berhasil dibuat! Silakan Login.")));
                  Navigator.pop(context); // Kembali ke Login
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.secondaryColor, // Hijau
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: authProvider.isLoading 
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Text('Daftar Akun'),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Kartu Pilihan (Theme Hijau)
  Widget _buildRoleCard({required String label, required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.secondaryColor.withOpacity(0.05) : Colors.white,
          border: Border.all(
            color: isSelected ? AppTheme.secondaryColor : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isSelected ? AppTheme.secondaryColor : Colors.grey[600],
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}