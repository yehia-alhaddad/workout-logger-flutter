import 'package:cloud_firestore/cloud_firestore.dart';
// ignore: unused_import
import 'package:mobile_app/utilities/constants.dart';
import 'package:mobile_app/models/alert.dart';



class AlertRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Add Alert
  Future<void> addAlert(Alert alert) async {
    await _firestore.collection('Alert').add(alert.toJson());
  }

  // Get Alert by ID
  Future<Alert?> getAlert(String alertId) async {
    DocumentSnapshot docSnapshot = await _firestore.collection('Alert').doc(alertId).get();

    if (docSnapshot.exists) {
      return Alert.fromJson(docSnapshot.data() as Map<String, dynamic>);
    }
    return null;
  }

  // Get all Alerts
  Future<List<Alert>> getAllAlerts() async {
    QuerySnapshot querySnapshot = await _firestore.collection('Alert').get();

    return querySnapshot.docs
        .map((doc) => Alert.fromJson(doc.data() as Map<String, dynamic>))
        .toList();
  }

  // Update Alert by ID
  Future<void> updateAlert(String alertId, Alert updatedAlert) async {
    await _firestore.collection('Alert').doc(alertId).update(updatedAlert.toJson());
  }
}
