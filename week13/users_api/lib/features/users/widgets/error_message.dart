import 'package:flutter/material.dart';

class ErrorMessage extends StatelessWidget {
  const ErrorMessage({
    super.key,
    required this.message,
    required this.onRetry,
    this.useFilledButton = false,
  });

  final String message;
  final VoidCallback onRetry;
  final bool useFilledButton;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(message),
          if (useFilledButton)
            FilledButton(onPressed: onRetry, child: const Text('Retry'))
          else
            TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}