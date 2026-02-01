import 'package:flutter/material.dart';
import '../error/failures.dart';

class AppErrorWidget extends StatelessWidget {
  final Object error;
  final VoidCallback? onRetry;
  final VoidCallback? onHelp;
  final String? customMessage;

  const AppErrorWidget({
    super.key,
    required this.error,
    this.onRetry,
    this.onHelp,
    this.customMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: getErrorColor(error).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                getErrorIcon(error),
                size: 64,
                color: getErrorColor(error),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              customMessage ?? getErrorTitle(error),
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              getErrorMessage(error),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: [
                if (onRetry != null)
                  ElevatedButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Try Again'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                  ),
                if (onHelp != null)
                  OutlinedButton.icon(
                    onPressed: onHelp,
                    icon: const Icon(Icons.help_outline),
                    label: const Text('Get Help'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData getErrorIcon(Object error) {
    if (error is Failure) {
      return error.when(
        server: (message, statusCode) => Icons.dns_outlined,
        network: (message) => Icons.wifi_off_outlined,
        cache: (message) => Icons.storage_outlined,
        validation: (message) => Icons.warning_outlined,
        timeout: (message) => Icons.timer_off_outlined,
        unknown: (message) => Icons.error_outline,
      );
    }
    return Icons.error_outline;
  }

  Color getErrorColor(Object error) {
    if (error is Failure) {
      return error.when(
        server: (message, statusCode) => Colors.red,
        network: (message) => Colors.orange,
        cache: (message) => Colors.purple,
        validation: (message) => Colors.amber,
        timeout: (message) => Colors.blue,
        unknown: (message) => Colors.grey,
      );
    }
    return Colors.red;
  }

  String getErrorTitle(Object error) {
    if (error is Failure) {
      return error.when(
        server: (message, statusCode) => 'Server Issue',
        network: (message) => 'Connection Problem',
        cache: (message) => 'Storage Issue',
        validation: (message) => 'Invalid Data',
        timeout: (message) => 'Request Timeout',
        unknown: (message) => 'Something Went Wrong',
      );
    }
    return 'Error Occurred';
  }

  String getErrorMessage(Object error) {
    if (error is Failure) {
      return error.when(
        server: (message, statusCode) => statusCode != null
            ? '$message (Code: $statusCode)'
            : message,
        network: (message) => message,
        cache: (message) => message,
        validation: (message) => message,
        timeout: (message) => message,
        unknown: (message) => message,
      );
    }
    return 'An unexpected error occurred. Please try again.';
  }
}