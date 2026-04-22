import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mobile_app/models/symptoms.dart';


class SymptomRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Add Symptom
  Future<void> addSymptom(Symptom symptom) async {
    await _firestore.collection('Symptoms').add(symptom.toJson());
  }

  // Get Symptom by ID
  Future<Symptom?> getSymptom(String symptomId) async {
    DocumentSnapshot docSnapshot = await _firestore.collection('Symptoms').doc(symptomId).get();

    if (docSnapshot.exists) {
      return Symptom.fromJson(docSnapshot.data() as Map<String, dynamic>);
    }
    return null;
  }

  // Get all Symptoms
  Future<List<Symptom>> getAllSymptoms() async {
    QuerySnapshot querySnapshot = await _firestore.collection('Symptoms').get();

    return querySnapshot.docs
        .map((doc) => Symptom.fromJson(doc.data() as Map<String, dynamic>))
        .toList();
  }

  // Update Symptom by ID
  Future<void> updateSymptom(String symptomId, Symptom updatedSymptom) async {
    await _firestore.collection('Symptoms').doc(symptomId).update(updatedSymptom.toJson());
  }
}

