import 'package:cloud_firestore/cloud_firestore.dart';
import '/core/shared/utils/password_hashing.dart';
import '/core/shared/models/user_model.dart';

class AuthRepository {
  final FirebaseFirestore _database = FirebaseFirestore.instance;

  Future<UserModel> login(String email, String pw) async {
    try {
      final data = await _database
          .collection('users')
          .where('email', isEqualTo: email.trim().toLowerCase())
          .limit(1)
          .get();

      if (data.docs.isEmpty) {
        throw 'No account found with this email.';
      }

      final user = UserModel.fromMap(data.docs.first.data());

      if (user.password != PasswordHashing.hash(pw)) {
        throw 'Incorrect password.';
      }

      return user;
    } on FirebaseException {
      throw 'Firebase error. Please try again.';
    } catch (e) {
      rethrow;
    }
  }
}
