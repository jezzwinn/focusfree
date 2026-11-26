import 'package:flutter/material.dart';

import '../../core/theme/design_tokens.dart';

/// Clearly-labelled stand-in for screens built in later milestones.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.milestone,
  });

  final String title;
  final IconData icon;
  final String milestone;

  @override
  Widget build(BuildContext context) {
    final ThemeData t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(FfSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 56, color: t.colorScheme.primary),
              const SizedBox(height: FfSpacing.md),
              Text('Coming in $milestone', style: t.textTheme.titleMedium),
              const SizedBox(height: FfSpacing.sm),
              Text('This screen is not implemented yet.',
                  style: t.textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
