import 'package:cloud_firestore/cloud_firestore.dart';

class Symptom {
  final String description;
  final String severity;
  final String symptomId;
  final DateTime timestamp;
  final String uid;

  Symptom({
    required this.description,
    required this.severity,
    required this.symptomId,
    required this.timestamp,
    required this.uid,
  });

  factory Symptom.fromJson(Map<String, dynamic> json) {
    return Symptom(
      description: json['description'],
      severity: json['severity'],
      symptomId: json['symptomID'],
      timestamp: (json['timestamp'] as Timestamp).toDate(),
      uid: json['uid'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'description': description,
      'severity': severity,
      'symptomID': symptomId,
      'timestamp': Timestamp.fromDate(timestamp),
      'uid': uid,
    };
  }
}
