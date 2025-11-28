import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme_app.dart';
import '../../widgets/medication_card.dart';
import '../../widgets/gradient_app_bar.dart'; // Pakai Header Gradient
import 'add_medication_screen.dart';
import '../../providers/medication_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/medication_model.dart';

class MedicationListScreen extends StatelessWidget {
  const MedicationListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil UID User
    final uid = Provider.of<AuthProvider>(context, listen: false).user?.uid;
    print("DEBUG: UID SAYA ADALAH -> $uid");
    final medProvider = Provider.of<MedicationProvider>(context, listen: false);

    return Scaffold(
      appBar: const GradientAppBar(
        title: "Manajemen Obat",
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Header Info Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.blue.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))
                ],
                border: Border.all(color: Colors.blue.withOpacity(0.1)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Daftar Obat Anda", style: TextStyle(color: AppTheme.primaryColor, fontSize: 18, fontWeight: FontWeight.bold)),
                  Text("Kelola obat yang rutin Anda minum di sini.", style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),

            // Tombol Tambah
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const AddMedicationScreen()));
                },
                icon: const Icon(Icons.add),
                label: const Text("Tambah Obat Baru"),
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.secondaryColor),
              ),
            ),
            const SizedBox(height: 24),

            // LIST OBAT REALTIME (STREAM BUILDER)
            Expanded(
              child: StreamBuilder<List<MedicationModel>>(
                stream: medProvider.getMedications(uid ?? ''), // Dengar data dari Firebase
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.medication_liquid, size: 60, color: Colors.grey[300]),
                          const SizedBox(height: 16),
                          Text("Belum ada obat tersimpan", style: TextStyle(color: Colors.grey[400])),
                        ],
                      ),
                    );
                  }

                  final medications = snapshot.data!;

                  return ListView.builder(
                    itemCount: medications.length,
                    itemBuilder: (context, index) {
                      final med = medications[index];
                      return MedicationCard(
                        name: med.name,
                        dosage: med.dosage,
                        frequency: med.frequency,
                        duration: med.duration.isEmpty ? '-' : med.duration,
                        onEdit: () {
                          // Fitur Edit (Next step jika mau)
                        },
                        onDelete: () {
                          // Konfirmasi Hapus
                          showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text("Hapus Obat?"),
                              content: Text("Apakah Anda yakin ingin menghapus ${med.name}?"),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Batal")),
                                TextButton(
                                  onPressed: () {
                                    medProvider.deleteMedication(med.id); // Hapus dari Firebase
                                    Navigator.pop(ctx);
                                  },
                                  child: const Text("Hapus", style: TextStyle(color: Colors.red)),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}