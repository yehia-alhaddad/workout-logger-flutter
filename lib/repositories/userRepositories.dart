import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mobile_app/models/users.dart';


class UserRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addUser(User user) async {
    await _firestore.collection('Users').add(user.toJson());
  }

  Future<User?> getUser(String uid) async {
    final query = await _firestore.collection('Users').where('uid', isEqualTo: uid).get();
    if (query.docs.isNotEmpty) {
      return User.fromJson(query.docs.first.data());
    }
    return null;
  }
}
