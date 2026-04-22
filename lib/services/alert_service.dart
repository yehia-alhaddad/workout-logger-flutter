// lib/services/alert_service.dart

import 'package:mobile_app/models/alert.dart';
import 'package:mobile_app/repositories/alertRepositories.dart';


class AlertService {
  final AlertRepository _alertRepository = AlertRepository();

  // Add an alert
  Future<void> addAlert(Alert alert) async {
    try {
      await _alertRepository.addAlert(alert);
    } catch (e) {
      throw Exception('Failed to add alert: $e');
    }
  }

  // Get an alert by alertId
  Future<Alert?> getAlert(String alertId) async {
    try {
      return await _alertRepository.getAlert(alertId);
    } catch (e) {
      throw Exception('Failed to get alert: $e');
    }
  }

  // Get all alerts
  Future<List<Alert>> getAllAlerts() async {
    try {
      return await _alertRepository.getAllAlerts();
    } catch (e) {
      throw Exception('Failed to get alerts: $e');
    }
  }

  // Update an alert
  Future<void> updateAlert(String alertId, Alert updatedAlert) async {
    try {
      await _alertRepository.updateAlert(alertId, updatedAlert);
    } catch (e) {
      throw Exception('Failed to update alert: $e');
    }
  }
}
