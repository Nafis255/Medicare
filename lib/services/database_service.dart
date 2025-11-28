import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/medication_model.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // 1. CREATE (Tambah Obat)
  Future<void> addMedication(MedicationModel medication) async {
    try {
      await _db.collection('medications').add(medication.toMap());
    } catch (e) {
      throw e.toString();
    }
  }

  // 2. READ (Ambil Data Obat user tertentu)
  // Kita pakai STREAM agar data update otomatis (Realtime)
  Stream<List<MedicationModel>> getMedications(String uid) {
    return _db
        .collection('medications')
        .where('uid', isEqualTo: uid) // Filter obat punya user ini saja
        .orderBy('createdAt', descending: true) // Urutkan dari yang terbaru
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return MedicationModel.fromMap(doc.data(), doc.id);
          }).toList();
        });
  }

  // 3. DELETE (Hapus Obat)
  Future<void> deleteMedication(String id) async {
    await _db.collection('medications').doc(id).delete();
  }

  // 4. UPDATE (Edit Obat - Opsional untuk nanti)
  Future<void> updateMedication(MedicationModel medication) async {
    await _db.collection('medications').doc(medication.id).update(medication.toMap());
  }
}