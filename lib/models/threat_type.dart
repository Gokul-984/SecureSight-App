enum ThreatType {
  fakeQR('Fake QR Code', '🔲'),
  suspiciousObject('Suspicious Object', '📦'),
  unknownDevice('Unknown Device', '📱');

  final String displayName;
  final String emoji;

  const ThreatType(this.displayName, this.emoji);

  static ThreatType fromString(String value) {
    return ThreatType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ThreatType.suspiciousObject,
    );
  }
}
