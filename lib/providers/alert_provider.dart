import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/alert_model.dart';
import '../services/database_helper.dart';
import '../services/mock_alert_generator.dart';

class AlertProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final MockAlertGenerator _mockGenerator = MockAlertGenerator.instance;

  List<AlertModel> _alerts = [];
  AlertModel? _currentAlert;
  StreamSubscription? _alertSubscription;
  int _todayAlertCount = 0;
  DateTime? _lastAlertTime;

  List<AlertModel> get alerts => _alerts;
  AlertModel? get currentAlert => _currentAlert;
  int get todayAlertCount => _todayAlertCount;
  DateTime? get lastAlertTime => _lastAlertTime;

  List<AlertModel> get sortedAlerts {
    final sorted = List<AlertModel>.from(_alerts);
    sorted.sort((a, b) => b.confidence.compareTo(a.confidence));
    return sorted;
  }

  AlertProvider() {
    _initialize();
  }

  Future<void> _initialize() async {
    await loadAlerts();
    await _updateStats();
  }

  Future<void> loadAlerts() async {
    _alerts = await _dbHelper.getAllAlerts();
    notifyListeners();
  }

  Future<void> _updateStats() async {
    _todayAlertCount = await _dbHelper.getTodayAlertCount();
    _lastAlertTime = await _dbHelper.getLastAlertTime();
    notifyListeners();
  }

  void startListeningForAlerts() {
    _alertSubscription?.cancel();
    _alertSubscription = _mockGenerator.generateAlertStream().listen((alert) {
      addAlert(alert);
      _currentAlert = alert;
      notifyListeners();
    });
  }

  void stopListeningForAlerts() {
    _alertSubscription?.cancel();
    _currentAlert = null;
    notifyListeners();
  }

  Future<void> addAlert(AlertModel alert) async {
    await _dbHelper.insertAlert(alert);
    _alerts.insert(0, alert);
    await _updateStats();
    notifyListeners();
  }

  Future<void> generateTestAlert() async {
    final alert = _mockGenerator.generateAlert();
    await addAlert(alert);
    _currentAlert = alert;
  }

  Future<void> updateAlert(AlertModel alert) async {
    await _dbHelper.updateAlert(alert);
    final index = _alerts.indexWhere((a) => a.id == alert.id);
    if (index != -1) {
      _alerts[index] = alert;
      notifyListeners();
    }
  }

  Future<void> markAlertAsReported(String alertId) async {
    final alert = _alerts.firstWhere((a) => a.id == alertId);
    final updatedAlert = alert.copyWith(userAction: 'reported');
    await updateAlert(updatedAlert);
  }

  Future<void> dismissAlert(String alertId) async {
    final alert = _alerts.firstWhere((a) => a.id == alertId);
    final updatedAlert = alert.copyWith(
      isDismissed: true,
      userAction: 'dismissed',
    );
    await updateAlert(updatedAlert);

    if (_currentAlert?.id == alertId) {
      _currentAlert = null;
    }
  }

  Future<void> deleteAlert(String alertId) async {
    await _dbHelper.deleteAlert(alertId);
    _alerts.removeWhere((a) => a.id == alertId);
    await _updateStats();
    notifyListeners();
  }

  void clearCurrentAlert() {
    _currentAlert = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _alertSubscription?.cancel();
    super.dispose();
  }
}
