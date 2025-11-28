import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme_app.dart';
import '../../widgets/custom_textfield.dart';
import '../../providers/medication_provider.dart';
import '../../providers/auth_provider.dart';

class AddMedicationScreen extends StatefulWidget {
  const AddMedicationScreen({super.key});

  @override
  State<AddMedicationScreen> createState() => _AddMedicationScreenState();
}

class _AddMedicationScreenState extends State<AddMedicationScreen> {
  // 1. Controllers
  final _nameController = TextEditingController();
  final _dosageController = TextEditingController();
  final _frequencyController = TextEditingController();
  final _durationController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _dosageController.dispose();
    _frequencyController.dispose();
    _durationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final medProvider = Provider.of<MedicationProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Tambah Obat Baru", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              label: "Nama Obat",
              hint: "Contoh: Paracetamol",
              controller: _nameController,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: "Dosis",
              hint: "Contoh: 500mg, 1 tablet",
              controller: _dosageController,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: "Frekuensi",
              hint: "Contoh: 3x sehari",
              controller: _frequencyController,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: "Durasi",
              hint: "Contoh: 7 hari",
              controller: _durationController,
            ),
            const SizedBox(height: 16),
            
            const Text("Catatan Dokter", style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _notesController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Catatan khusus dari dokter...",
                fillColor: const Color(0xFFF9FAFB),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 32),

            // 2. Tombol Simpan Logic
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: medProvider.isLoading ? null : () async {
                  // Validasi
                  if (_nameController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Nama obat wajib diisi")));
                    return;
                  }

                  // Ambil UID User yang sedang login
                  String? uid = authProvider.user?.uid;
                  if (uid == null) return;

                  // Kirim ke Firebase
                  bool success = await medProvider.addMedication(
                    uid: uid,
                    name: _nameController.text,
                    dosage: _dosageController.text,
                    frequency: _frequencyController.text,
                    duration: _durationController.text,
                    notes: _notesController.text,
                    context: context,
                  );

                  if (success && context.mounted) {
                    Navigator.pop(context); // Tutup form
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Obat berhasil disimpan!")));
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.secondaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: medProvider.isLoading 
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white))
                  : const Text("Simpan Obat"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}