import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/alert_provider.dart';
import '../providers/scan_provider.dart';
import '../widgets/status_card.dart';
import '../theme/app_theme.dart';
import 'alert_detail_screen.dart';
import 'threat_history_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final alertProvider = context.read<AlertProvider>();
      alertProvider.addListener(_checkForNewAlert);
    });
  }

  void _checkForNewAlert() {
    final alertProvider = context.read<AlertProvider>();
    if (alertProvider.currentAlert != null && mounted) {
      _showAlertPopup(alertProvider.currentAlert!);
      alertProvider.clearCurrentAlert();
    }
  }

  void _showAlertPopup(alert) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 32),
            const SizedBox(width: 12),
            const Text('New Threat Detected'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              alert.threatType.displayName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text('Confidence: ${alert.confidence.toStringAsFixed(1)}%'),
            Text('Risk Level: ${alert.riskLevel.displayName}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Dismiss'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AlertDetailScreen(alert: alert),
                ),
              );
            },
            child: const Text('View Details'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SecureSight'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ThreatHistoryScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSystemStatusSection(),
              const SizedBox(height: 24),
              _buildDeviceStatusSection(),
              const SizedBox(height: 24),
              _buildThreatSummarySection(),
              const SizedBox(height: 32),
              _buildScanButton(),
              const SizedBox(height: 24),
              _buildTestAlertButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSystemStatusSection() {
    return Consumer<ScanProvider>(
      builder: (context, scanProvider, _) {
        final isActive = scanProvider.isScanning;
        return Card(
          color: isActive ? AppTheme.successColor : Colors.grey[300],
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Icon(
                  isActive ? Icons.lock : Icons.lock_open,
                  size: 48,
                  color: Colors.white,
                ),
                const SizedBox(height: 12),
                Text(
                  'System Status',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  scanProvider.systemStatus,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDeviceStatusSection() {
    return Consumer<ScanProvider>(
      builder: (context, scanProvider, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Device Status',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            StatusCard(
              title: 'Camera',
              value: scanProvider.isCameraConnected ? 'Connected' : 'Disconnected',
              icon: Icons.camera_alt,
              color: scanProvider.isCameraConnected
                  ? AppTheme.successColor
                  : AppTheme.errorColor,
            ),
            const SizedBox(height: 8),
            StatusCard(
              title: 'AI Engine',
              value: scanProvider.isAIEngineRunning ? 'Running' : 'Stopped',
              icon: Icons.psychology,
              color: scanProvider.isAIEngineRunning
                  ? AppTheme.successColor
                  : AppTheme.errorColor,
            ),
            const SizedBox(height: 8),
            StatusCard(
              title: 'Offline Mode',
              value: scanProvider.isOfflineMode ? 'Enabled' : 'Disabled',
              icon: Icons.cloud_off,
              color: scanProvider.isOfflineMode
                  ? AppTheme.infoColor
                  : Colors.grey,
            ),
          ],
        );
      },
    );
  }

  Widget _buildThreatSummarySection() {
    return Consumer<AlertProvider>(
      builder: (context, alertProvider, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Threat Summary',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildSummaryItem(
                          context,
                          'Today',
                          alertProvider.todayAlertCount.toString(),
                          Icons.warning_amber_rounded,
                        ),
                        Container(
                          width: 1,
                          height: 50,
                          color: Colors.grey[300],
                        ),
                        _buildSummaryItem(
                          context,
                          'Last Alert',
                          alertProvider.lastAlertTime != null
                              ? DateFormat('hh:mm a').format(alertProvider.lastAlertTime!)
                              : 'None',
                          Icons.access_time,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSummaryItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Column(
      children: [
        Icon(icon, size: 32, color: Theme.of(context).primaryColor),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
        ),
      ],
    );
  }

  Widget _buildScanButton() {
    return Consumer<ScanProvider>(
      builder: (context, scanProvider, _) {
        final alertProvider = context.read<AlertProvider>();

        return ElevatedButton(
          onPressed: () {
            scanProvider.toggleScan();
            if (scanProvider.isScanning) {
              alertProvider.startListeningForAlerts();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Scan started - Monitoring for threats'),
                  backgroundColor: AppTheme.successColor,
                ),
              );
            } else {
              alertProvider.stopListeningForAlerts();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Scan stopped'),
                ),
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: scanProvider.isScanning
                ? AppTheme.errorColor
                : AppTheme.successColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                scanProvider.isScanning ? Icons.stop : Icons.play_arrow,
                size: 28,
              ),
              const SizedBox(width: 12),
              Text(
                scanProvider.isScanning ? 'Stop Scan' : 'Start Scan',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTestAlertButton() {
    return OutlinedButton(
      onPressed: () {
        final alertProvider = context.read<AlertProvider>();
        alertProvider.generateTestAlert();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Test alert generated'),
            duration: Duration(seconds: 2),
          ),
        );
      },
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
      child: const Text('Generate Test Alert'),
    );
  }

  @override
  void dispose() {
    final alertProvider = context.read<AlertProvider>();
    alertProvider.removeListener(_checkForNewAlert);
    super.dispose();
  }
}
