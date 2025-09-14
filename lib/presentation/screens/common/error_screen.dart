import 'package:flutter/material.dart';
import 'package:edutrack_app/presentation/widgets/custom_button.dart';

class ErrorScreen extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onRetry;
  final String? retryText;

  const ErrorScreen({
    super.key,
    required this.title,
    required this.message,
    this.onRetry,
    this.retryText = 'Try Again',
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
                Icons.error_outline,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 24),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              if (onRetry != null)
                CustomButton(
                  onPressed: onRetry,
                  text: retryText!,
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