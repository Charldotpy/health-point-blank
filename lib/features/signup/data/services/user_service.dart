import 'package:cloud_firestore/cloud_firestore.dart';
import '/core/shared/models/user_model.dart';

class UserService {
  final FirebaseFirestore _database = FirebaseFirestore.instance;

  Future<String?> createUser(UserModel user) async {
    try {
      final Map<String, dynamic> data = user.toMap();

      await _database.collection('users').add(data);
      return null;
    } on FirebaseException catch (e) {
      return e.message ?? 'Firebase error. Please try again.';
    } catch (e) {
      return 'System encountered an error. Please try again.';
    }
  }
}
