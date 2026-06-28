import 'package:cloud_firestore/cloud_firestore.dart';
import '/core/shared/models/user_model.dart';

class UserRepository {
  final FirebaseFirestore _database = FirebaseFirestore.instance;

  Future<UserModel?> searchUser(String query) async {
    if (query.isEmpty) return null;

    final data = await _database
        .collection('users')
        .where('email', isEqualTo: query)
        .limit(1)
        .get();

    if (data.docs.isEmpty) return null;

    return UserModel.fromMap(data.docs.first.data());
  }
}
