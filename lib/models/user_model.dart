class UserModel {
  final String uid;
  final String email;
  final String name;
  final String role; // 'Pasien' atau 'Keluarga'

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
    required this.role,
  });

  // Mengubah Data dari Firestore (Map) ke Object Dart
  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    return UserModel(
      uid: uid,
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      role: map['role'] ?? 'Pasien',
    );
  }

  // Mengubah Object Dart ke Map (untuk disimpan ke Firestore)
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'role': role,
    };
  }
}