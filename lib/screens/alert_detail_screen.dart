import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/alert_model.dart';
import '../providers/alert_provider.dart';
import '../widgets/risk_badge.dart';
import '../widgets/alert_action_sheet.dart';
import '../theme/app_theme.dart';

class AlertDetailScreen extends StatelessWidget {
  final AlertModel alert;

  const AlertDetailScreen({
    super.key,
    required this.alert,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Threat Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              AlertActionSheet.show(
                context,
                alert: alert,
                onDismiss: () => _handleDismiss(context),
                onReport: () => _handleReport(context),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(context),
            const SizedBox(height: 24),
            _buildDetailsSection(context),
            const SizedBox(height: 24),
            _buildActionsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: alert.riskLevel.color.withOpacity(0.1),
        border: Border(
          bottom: BorderSide(
            color: alert.riskLevel.color.withOpacity(0.3),
            width: 2,
          ),
        ),
      ),
      child: Column(
        children: [
          Text(
            alert.threatType.emoji,
            style: const TextStyle(fontSize: 80),
          ),
          const SizedBox(height: 16),
          Text(
            alert.threatType.displayName,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          RiskBadge(riskLevel: alert.riskLevel),
        ],
      ),
    );
  }

  Widget _buildDetailsSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Alert Details',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          _buildDetailCard(
            context,
            'Confidence Score',
            '${alert.confidence.toStringAsFixed(1)}%',
            Icons.analytics,
            AppTheme.infoColor,
          ),
          const SizedBox(height: 12),
          _buildDetailCard(
            context,
            'Alert ID',
            alert.id,
            Icons.fingerprint,
            Colors.grey,
          ),
          const SizedBox(height: 12),
          _buildDetailCard(
            context,
            'Detected At',
            DateFormat('MMMM dd, yyyy • hh:mm:ss a').format(alert.timestamp),
            Icons.access_time,
            Colors.grey,
          ),
          const SizedBox(height: 12),
          _buildDetailCard(
            context,
            'Risk Level',
            alert.riskLevel.displayName,
            Icons.shield,
            alert.riskLevel.color,
          ),
          if (alert.userAction != null) ...[
            const SizedBox(height: 12),
            _buildDetailCard(
              context,
              'User Action',
              alert.userAction!.toUpperCase(),
              Icons.person,
              Colors.purple,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionsSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Actions',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => _handleReport(context),
            icon: const Icon(Icons.flag),
            label: const Text('Report as Critical'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.warningColor,
              foregroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => _handleDismiss(context),
            icon: const Icon(Icons.close),
            label: const Text('Dismiss Alert'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.errorColor,
            ),
          ),
        ],
      ),
    );
  }

  void _handleReport(BuildContext context) {
    final alertProvider = context.read<AlertProvider>();
    alertProvider.markAlertAsReported(alert.id);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Alert marked as critical and reported'),
        backgroundColor: AppTheme.warningColor,
      ),
    );

    Navigator.pop(context);
  }

  void _handleDismiss(BuildContext context) {
    final alertProvider = context.read<AlertProvider>();
    alertProvider.dismissAlert(alert.id);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Alert dismissed'),
      ),
    );

    Navigator.pop(context);
  }
}
