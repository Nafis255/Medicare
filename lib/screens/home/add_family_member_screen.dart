import 'package:flutter/material.dart';
import '../../core/theme_app.dart';
import '../../widgets/custom_textfield.dart';

class AddFamilyMemberScreen extends StatelessWidget {
  const AddFamilyMemberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Tambah Anggota Keluarga", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text(
              "Hubungkan Akun Orang Tua",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Masukkan email akun Medicare yang digunakan oleh orang tua Anda untuk memantau kesehatan mereka.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 32),
            
            const CustomTextField(
              label: "Email Akun Orang Tua",
              hint: "contoh: ayah@email.com",
              icon: Icons.email_outlined,
            ),
            const SizedBox(height: 16),
            
            // Dropdown Hubungan
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Hubungan", style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      value: "Ayah",
                      items: ["Ayah", "Ibu", "Kakek", "Nenek", "Lainnya"]
                          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (val) {},
                    ),
                  ),
                ),
              ],
            ),
            
            const Spacer(),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Permintaan pemantauan dikirim")),
                  );
                },
                child: const Text("Kirim Permintaan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}