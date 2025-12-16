import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/alert_model.dart';

class AlertActionSheet extends StatelessWidget {
  final AlertModel alert;
  final VoidCallback onDismiss;
  final VoidCallback onReport;

  const AlertActionSheet({
    super.key,
    required this.alert,
    required this.onDismiss,
    required this.onReport,
  });

  static void show(
    BuildContext context, {
    required AlertModel alert,
    required VoidCallback onDismiss,
    required VoidCallback onReport,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => AlertActionSheet(
        alert: alert,
        onDismiss: onDismiss,
        onReport: onReport,
      ),
    );
  }

  void _copyAlertData(BuildContext context) {
    final data = '''
Alert ID: ${alert.id}
Threat Type: ${alert.threatType.displayName}
Confidence: ${alert.confidence}%
Risk Level: ${alert.riskLevel.displayName}
Timestamp: ${alert.timestamp}
''';

    Clipboard.setData(ClipboardData(text: data));
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Alert data copied to clipboard')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Alert Actions',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.visibility, color: Colors.blue),
            title: const Text('View Details'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.copy, color: Colors.grey),
            title: const Text('Copy Alert Data'),
            onTap: () => _copyAlertData(context),
          ),
          ListTile(
            leading: const Icon(Icons.flag, color: Colors.orange),
            title: const Text('Report as Critical'),
            onTap: () {
              Navigator.pop(context);
              onReport();
            },
          ),
          ListTile(
            leading: const Icon(Icons.close, color: Colors.red),
            title: const Text('Dismiss Alert'),
            onTap: () {
              Navigator.pop(context);
              onDismiss();
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
