import 'package:flutter/material.dart';
import '../../core/theme_app.dart';
import '../../widgets/family_card.dart';
import '../profile/profile_screen.dart'; // Import Profil
import 'add_family_member_screen.dart';
import 'patient_detail_screen.dart';

class FamilyHomeScreen extends StatelessWidget {
  const FamilyHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Header Gradient (Mirip Home Pasien, tapi ada badge Mode Keluarga)
            Container(
              padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 30),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  // Kita bedakan sedikit gradiennya (Lebih ke Hijau/Teal)
                  colors: [Color(0xFF059669), Color(0xFF34D399)], 
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Halo, Kak Budi!", // Nama Penjaga
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.security, color: Colors.white, size: 16),
                                SizedBox(width: 8),
                                Text(
                                  "Mode Keluarga",
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      // Tombol Profil
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const ProfileScreen()),
                          );
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withOpacity(0.2),
                          child: const Icon(Icons.person, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // 2. Statistik Ringkas (Cards)
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Anggota", style: TextStyle(color: Colors.grey)),
                              SizedBox(height: 4),
                              Text("2", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                              Text("Dipantau", style: TextStyle(fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Kepatuhan", style: TextStyle(color: Colors.grey)),
                              SizedBox(height: 4),
                              Text("89%", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                              Text("Rata-rata", style: TextStyle(fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 3. Konten Utama (Daftar Anggota Keluarga)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Anggota Keluarga",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const AddFamilyMemberScreen()),
                          );
                        },
                        child: const Text("Tambah"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  GestureDetector( 
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PatientDetailScreen(name: "Pak Ahmad"),
                        ),
                      );
                    },
                    child: FamilyCard(
                      name: "Pak Ahmad",
                      role: "Ayah",
                      compliance: 85,
                      isWarning: true,
                      status: "2 dosis terlewat (Hari ini)",
                      onRemind: () {
                        // Logic kirim pengingat (SnackBar)
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Pengingat dikirim ke Pak Ahmad")),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}