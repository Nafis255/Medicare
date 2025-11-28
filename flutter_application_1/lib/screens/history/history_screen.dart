import 'package:flutter/material.dart';
import '../../core/theme_app.dart';
import '../../widgets/summary_chart.dart';
import '../../widgets/gradient_app_bar.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: const GradientAppBar(
        title: "Riwayat Konsumsi",
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // 1. Kartu Ringkasan Persentase
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Tingkat Kepatuhan", style: TextStyle(color: Colors.grey)),
                      SizedBox(height: 4),
                      Text(
                        "82%", // Dummy Value
                        style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.secondaryColor),
                      ),
                      Text("7 Hari Terakhir", style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                  // Progress Circle Sederhana
                  SizedBox(
                    height: 60,
                    width: 60,
                    child: CircularProgressIndicator(
                      value: 0.82,
                      strokeWidth: 8,
                      backgroundColor: Colors.grey[200],
                      color: AppTheme.secondaryColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 2. Grafik Mingguan
            const Text(
              "Grafik Kepatuhan Mingguan",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const SummaryChart(), // Panggil Widget Grafik
            ),
            const SizedBox(height: 24),

            // 3. List Riwayat Harian
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Riwayat Harian",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),

            // Item List Dummy 1 (Berhasil)
            _buildHistoryItem(
              date: "Kamis, 27 Nov 2025",
              medName: "Paracetamol",
              time: "08:00",
              status: "Diminum",
              isSuccess: true,
            ),
            // Item List Dummy 2 (Gagal/Lewat)
            _buildHistoryItem(
              date: "Kamis, 27 Nov 2025",
              medName: "Amlodipine",
              time: "08:00",
              status: "Dilewati",
              isSuccess: false,
            ),
             // Item List Dummy 3 (Berhasil)
            _buildHistoryItem(
              date: "Rabu, 26 Nov 2025",
              medName: "Vitamin C",
              time: "09:00",
              status: "Diminum",
              isSuccess: true,
            ),
          ],
        ),
      ),
    );
  }

  // Helper Widget untuk Item List (Clean Code dalam satu file)
  Widget _buildHistoryItem({
    required String date,
    required String medName,
    required String time,
    required String status,
    required bool isSuccess,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            isSuccess ? Icons.check_circle : Icons.cancel,
            color: isSuccess ? AppTheme.secondaryColor : AppTheme.errorColor,
            size: 30,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(medName, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isSuccess ? Colors.green[50] : Colors.red[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: isSuccess ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(time, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }
}