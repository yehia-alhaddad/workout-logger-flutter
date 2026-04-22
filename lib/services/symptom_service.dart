// lib/services/symptom_service.dart

import 'package:mobile_app/models/symptoms.dart';
import 'package:mobile_app/repositories/symptomRepositories.dart';

class SymptomService {
  final SymptomRepository _symptomRepository = SymptomRepository();

  // Add a symptom
  Future<void> addSymptom(Symptom symptom) async {
    try {
      await _symptomRepository.addSymptom(symptom);
    } catch (e) {
      throw Exception('Failed to add symptom: $e');
    }
  }

  // Get a symptom by symptomId
  Future<Symptom?> getSymptom(String symptomId) async {
    try {
      return await _symptomRepository.getSymptom(symptomId);
    } catch (e) {
      throw Exception('Failed to get symptom: $e');
    }
  }

  // Get all symptoms
  Future<List<Symptom>> getAllSymptoms() async {
    try {
      return await _symptomRepository.getAllSymptoms();
    } catch (e) {
      throw Exception('Failed to get symptoms: $e');
    }
  }

  // Update a symptom
  Future<void> updateSymptom(String symptomId, Symptom updatedSymptom) async {
    try {
      await _symptomRepository.updateSymptom(symptomId, updatedSymptom);
    } catch (e) {
      throw Exception('Failed to update symptom: $e');
    }
  }
}
