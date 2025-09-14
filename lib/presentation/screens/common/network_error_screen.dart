import 'package:flutter/material.dart';
import 'package:edutrack_app/presentation/widgets/custom_button.dart';

class NetworkErrorScreen extends StatelessWidget {
  final VoidCallback onRetry;
  final String errorMessage;

  const NetworkErrorScreen({
    super.key,
    required this.onRetry,
    this.errorMessage = 'Network connection failed',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.wifi_off,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 24),
              Text(
                'Connection Error',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                errorMessage,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              CustomButton(
                onPressed: onRetry,
                text: 'Retry',
                icon: Icons.refresh,
              ),
              const SizedBox(height: 16),
              CustomButton(
                onPressed: () => Navigator.maybePop(context),
                text: 'Go Back',
                variant: ButtonVariant.text,
              ),
            ],
          ),
        ),
      ),
    );
  }
}