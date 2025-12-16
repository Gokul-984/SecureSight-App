import 'package:flutter/foundation.dart';

class ScanProvider with ChangeNotifier {
  bool _isScanning = false;
  bool _isCameraConnected = true;
  bool _isAIEngineRunning = true;
  bool _isOfflineMode = true;

  bool get isScanning => _isScanning;
  bool get isCameraConnected => _isCameraConnected;
  bool get isAIEngineRunning => _isAIEngineRunning;
  bool get isOfflineMode => _isOfflineMode;

  String get systemStatus => _isScanning ? 'ACTIVE' : 'INACTIVE';

  void toggleScan() {
    _isScanning = !_isScanning;
    notifyListeners();
  }

  void startScan() {
    _isScanning = true;
    notifyListeners();
  }

  void stopScan() {
    _isScanning = false;
    notifyListeners();
  }

  void updateDeviceStatus({
    bool? camera,
    bool? aiEngine,
    bool? offlineMode,
  }) {
    if (camera != null) _isCameraConnected = camera;
    if (aiEngine != null) _isAIEngineRunning = aiEngine;
    if (offlineMode != null) _isOfflineMode = offlineMode;
    notifyListeners();
  }
}
