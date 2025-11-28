import 'package:flutter/material.dart';
import '../../core/theme_app.dart';
import '../../widgets/family_card.dart';
import '../../widgets/gradient_app_bar.dart';

class FamilyMonitorScreen extends StatelessWidget {
  const FamilyMonitorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: const GradientAppBar(
        title: "Pemantauan Keluarga",
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Tombol Tambah Anggota (Besar Biru)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Logic tambah keluarga (Popup/Screen baru)
                },
                icon: const Icon(Icons.person_add),
                label: const Text("Tambah Anggota Keluarga"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Header Statistik Ringkas
            Row(
              children: [
                Expanded(
                  child: _buildStatCard("Anggota", "2", Icons.people),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard("Rata-rata", "89%", Icons.show_chart),
                ),
              ],
            ),
            const SizedBox(height: 24),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Daftar Keluarga", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 16),

            // List Kartu Keluarga
            FamilyCard(
              name: "Pak Ahmad",
              role: "Ayah",
              compliance: 85,
              isWarning: true,
              status: "2 dosis terlewat dalam 7 hari terakhir",
              onRemind: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Notifikasi pengingat dikirim ke Pak Ahmad")),
                );
              },
            ),
            FamilyCard(
              name: "Ibu Ratna",
              role: "Ibu",
              compliance: 92,
              isWarning: false,
              status: "Aman",
              onRemind: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppTheme.primaryColor),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            ],
          )
        ],
      ),
    );
  }
}