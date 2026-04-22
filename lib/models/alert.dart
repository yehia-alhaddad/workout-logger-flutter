import 'package:cloud_firestore/cloud_firestore.dart';

class Alert {
  final String alertId;
  final String description;
  final String alertLevel;
  final String location;
  final DateTime timestamp;

  Alert({
    required this.alertId,
    required this.description,
    required this.alertLevel,
    required this.location,
    required this.timestamp,
  });

  factory Alert.fromJson(Map<String, dynamic> json) {
    return Alert(
      alertId: json['alertID'],
      description: json['description'],
      alertLevel: json['alertLevel'],
      location: json['location'],
      timestamp: (json['timeStamp'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'alertID': alertId,
      'description': description,
      'alertLevel': alertLevel,
      'location': location,
      'timeStamp': Timestamp.fromDate(timestamp),
    };
  }
}
