class MedicationModel {
  final String id;
  final String uid; // ID Pemilik Obat (User ID)
  final String name;
  final String dosage;
  final String frequency; // 1x Sehari, dll
  final String duration;
  final String notes;

  MedicationModel({
    required this.id,
    required this.uid,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.duration,
    required this.notes,
  });

  // Dari Firestore ke Aplikasi
  factory MedicationModel.fromMap(Map<String, dynamic> map, String id) {
    return MedicationModel(
      id: id,
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      dosage: map['dosage'] ?? '',
      frequency: map['frequency'] ?? '',
      duration: map['duration'] ?? '',
      notes: map['notes'] ?? '',
    );
  }

  // Dari Aplikasi ke Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'dosage': dosage,
      'frequency': frequency,
      'duration': duration,
      'notes': notes,
      'createdAt': DateTime.now().millisecondsSinceEpoch, // Biar bisa diurutkan
    };
  }
}