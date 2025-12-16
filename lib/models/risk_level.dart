import 'package:flutter/material.dart';

enum RiskLevel {
  high('High Risk', Colors.red, 80),
  medium('Medium Risk', Colors.orange, 50),
  low('Low Risk', Colors.green, 0);

  final String displayName;
  final Color color;
  final int minConfidence;

  const RiskLevel(this.displayName, this.color, this.minConfidence);

  static RiskLevel fromConfidence(double confidence) {
    if (confidence > 80) return RiskLevel.high;
    if (confidence >= 50) return RiskLevel.medium;
    return RiskLevel.low;
  }

  String get emoji {
    switch (this) {
      case RiskLevel.high:
        return '🔴';
      case RiskLevel.medium:
        return '🟠';
      case RiskLevel.low:
        return '🟢';
    }
  }
}
