import 'package:flutter/material.dart';
import '../../core/theme_app.dart';
import '../../widgets/schedule_card.dart';
import 'set_schedule_screen.dart';
import '../../widgets/gradient_app_bar.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: const GradientAppBar(
        title: "Jadwal Minum Obat",
      ),
      
      // TAMBAHKAN Tombol Besar di Bawah Sini
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SetScheduleScreen()),
          );
        },
        label: const Text("Atur Jadwal Obat"), // Teks jelas
        icon: const Icon(Icons.edit_calendar), // Ikon kalender edit
        backgroundColor: AppTheme.secondaryColor, // Warna Hijau (Action)
      ),
      
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Highlight Obat Berikutnya (Tetap sama)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryColor, Color(0xFF60A5FA)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Obat Berikutnya:",
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.medication, color: AppTheme.primaryColor),
                      ),
                      SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Amlodipine",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "5mg • Sesudah makan",
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            const Text(
              "Hari Ini",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // List Jadwal (Tetap sama)
            ScheduleCard(
              medicineName: "Amlodipine",
              dosage: "5mg • 1x Sehari",
              time: "08:00 Pagi",
              instruction: "Sesudah makan pagi",
              isCompleted: true, 
              onTap: () {},
            ),
            ScheduleCard(
              medicineName: "Metformin",
              dosage: "500mg • 2x Sehari",
              time: "13:00 Siang",
              instruction: "Bersama makan",
              isCompleted: false, 
              onTap: () {},
            ),
             // Tambahkan spacer di bawah agar list tidak tertutup tombol
             const SizedBox(height: 80), 
          ],
        ),
      ),
    );
  }
}