class UserModel {
  final String username;
  final String password; // DEMO saja. Di aplikasi asli jangan simpan password polos.
  final String fullName;
  final String email;
  final String dateOfBirth;
  final String gender;
  final String phone;

  const UserModel({
    required this.username,
    required this.password,
    required this.fullName,
    required this.email,
    required this.dateOfBirth,
    required this.gender,
    required this.phone,
  });

  // Ubah dari format DB ('Laki-laki'/'Perempuan') ke tampilan UI ('Male'/'Female')
  String get displayGender {
    switch (gender) {
      case 'Laki-laki':
        return 'Male';
      case 'Perempuan':
        return 'Female';
      default:
        return gender;
    }
  }

  // Ubah dari pilihan UI ('Male'/'Female') ke format DB ('Laki-laki'/'Perempuan')
  static String toDbGender(String displayGender) {
    switch (displayGender) {
      case 'Male':
        return 'Laki-laki';
      case 'Female':
        return 'Perempuan';
      default:
        return displayGender;
    }
  }

  UserModel copyWith({
    String? fullName,
    String? email,
    String? dateOfBirth,
    String? gender,
    String? phone,
  }) {
    return UserModel(
      username: username,
      password: password,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
    );
  }
}
