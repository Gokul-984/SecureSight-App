import 'risk_level.dart';
import 'threat_type.dart';

class AlertModel {
  final String id;
  final ThreatType threatType;
  final double confidence;
  final DateTime timestamp;
  final String? imageUrl;
  final String? userAction;
  final bool isDismissed;

  AlertModel({
    required this.id,
    required this.threatType,
    required this.confidence,
    required this.timestamp,
    this.imageUrl,
    this.userAction,
    this.isDismissed = false,
  });

  RiskLevel get riskLevel => RiskLevel.fromConfidence(confidence);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'threat_type': threatType.name,
      'confidence': confidence,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'image_url': imageUrl,
      'user_action': userAction,
      'is_dismissed': isDismissed ? 1 : 0,
    };
  }

  factory AlertModel.fromMap(Map<String, dynamic> map) {
    return AlertModel(
      id: map['id'] as String,
      threatType: ThreatType.fromString(map['threat_type'] as String),
      confidence: (map['confidence'] as num).toDouble(),
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp'] as int),
      imageUrl: map['image_url'] as String?,
      userAction: map['user_action'] as String?,
      isDismissed: (map['is_dismissed'] as int) == 1,
    );
  }

  factory AlertModel.fromJson(Map<String, dynamic> json) {
    return AlertModel(
      id: json['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
      threatType: ThreatType.fromString(json['threat_type'] ?? 'suspiciousObject'),
      confidence: (json['confidence'] ?? 0.0).toDouble(),
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : DateTime.now(),
      imageUrl: json['image_url'],
    );
  }

  AlertModel copyWith({
    String? id,
    ThreatType? threatType,
    double? confidence,
    DateTime? timestamp,
    String? imageUrl,
    String? userAction,
    bool? isDismissed,
  }) {
    return AlertModel(
      id: id ?? this.id,
      threatType: threatType ?? this.threatType,
      confidence: confidence ?? this.confidence,
      timestamp: timestamp ?? this.timestamp,
      imageUrl: imageUrl ?? this.imageUrl,
      userAction: userAction ?? this.userAction,
      isDismissed: isDismissed ?? this.isDismissed,
    );
  }
}
