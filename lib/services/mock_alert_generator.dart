import 'dart:async';
import 'dart:math';
import '../models/alert_model.dart';
import '../models/threat_type.dart';

class MockAlertGenerator {
  static final MockAlertGenerator instance = MockAlertGenerator._init();
  Timer? _timer;
  final Random _random = Random();

  MockAlertGenerator._init();

  Stream<AlertModel> generateAlertStream() async* {
    while (true) {
      await Future.delayed(Duration(seconds: 10 + _random.nextInt(20)));
      yield _generateRandomAlert();
    }
  }

  AlertModel _generateRandomAlert() {
    final threatTypes = ThreatType.values;
    final threatType = threatTypes[_random.nextInt(threatTypes.length)];
    final confidence = 30.0 + _random.nextDouble() * 70.0;

    return AlertModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      threatType: threatType,
      confidence: double.parse(confidence.toStringAsFixed(2)),
      timestamp: DateTime.now(),
      imageUrl: null,
    );
  }

  AlertModel generateAlert({
    ThreatType? type,
    double? confidence,
  }) {
    return AlertModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      threatType: type ?? ThreatType.values[_random.nextInt(ThreatType.values.length)],
      confidence: confidence ?? double.parse((30.0 + _random.nextDouble() * 70.0).toStringAsFixed(2)),
      timestamp: DateTime.now(),
      imageUrl: null,
    );
  }

  List<Map<String, dynamic>> getSampleAlertJsons() {
    return [
      {
        'id': '1',
        'threat_type': 'fakeQR',
        'confidence': 92.5,
        'timestamp': DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
        'image_url': null,
      },
      {
        'id': '2',
        'threat_type': 'unknownDevice',
        'confidence': 78.3,
        'timestamp': DateTime.now().subtract(const Duration(hours: 5)).toIso8601String(),
        'image_url': null,
      },
      {
        'id': '3',
        'threat_type': 'suspiciousObject',
        'confidence': 45.8,
        'timestamp': DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
        'image_url': null,
      },
    ];
  }
}
