class UserModel {
  final String email;
  final String dob;
  final String password;
  final String createdAt;

  UserModel({
    required this.email,
    required this.dob,
    required this.password,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'email': email.trim().toLowerCase(),
      'dob': dob,
      'password': password,
      'createdAt': createdAt,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> user) {
    return UserModel(
      email: user['email'],
      dob: user['dob'],
      password: user['password'],
      createdAt: user['createdAt'],
    );
  }
}
