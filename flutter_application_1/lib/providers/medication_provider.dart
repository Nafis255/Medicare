import 'package:flutter/material.dart';
import '../models/medication_model.dart';
import '../services/database_service.dart';

class MedicationProvider with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  // Tambah Obat
  Future<bool> addMedication({
    required String uid, // ID User yang sedang login
    required String name,
    required String dosage,
    required String frequency,
    required String duration,
    required String notes,
    required BuildContext context,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Buat object model (ID dikosongkan dulu karena digenerate Firestore)
      MedicationModel newMed = MedicationModel(
        id: '', 
        uid: uid,
        name: name,
        dosage: dosage,
        frequency: frequency,
        duration: duration,
        notes: notes,
      );

      await _dbService.addMedication(newMed);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
      return false;
    }
  }

  // Hapus Obat
  Future<void> deleteMedication(String id) async {
    await _dbService.deleteMedication(id);
  }

  // Ambil Stream Data (Untuk dipasang di List)
  Stream<List<MedicationModel>> getMedications(String uid) {
    return _dbService.getMedications(uid);
  }
}