// lib/repositories/user_auth_repository.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mobile_app/models/user_auth.dart';



class UserAuthRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Add User Authentication
  Future<void> addUserAuth(UserAuth userAuth) async {
    await _firestore.collection('User_Auth').add(userAuth.toJson());
  }

  // Get User Authentication by UID
  Future<UserAuth?> getUserAuth(String uid) async {
    QuerySnapshot querySnapshot = await _firestore
        .collection('User_Auth')
        .where('uid', isEqualTo: uid)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      return UserAuth.fromJson(querySnapshot.docs.first.data() as Map<String, dynamic>);
    }
    return null;
  }

  // Update User Authentication by UID
  Future<void> updateUserAuth(String uid, UserAuth updatedAuth) async {
    QuerySnapshot querySnapshot = await _firestore
        .collection('User_Auth')
        .where('uid', isEqualTo: uid)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      await _firestore
          .collection('User_Auth')
          .doc(querySnapshot.docs.first.id)
          .update(updatedAuth.toJson());
    }
  }
}
