import 'package:flutter/material.dart';

import '../theme/cinema_typography.dart';

/// Text is supplied by the screen so localized copy and retry actions survive.
class CinemaEmptyState extends StatelessWidget {
  const CinemaEmptyState({
    super.key,
    required this.title,
    required this.icon,
    this.message,
    this.action,
  });

  final String title;
  final IconData icon;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ExcludeSemantics(
                child: Icon(icon, size: 40, color: theme.colorScheme.primary),
              ),
              const SizedBox(height: 16),
              Text(title, textAlign: TextAlign.center,
                style: cinemaTitleStyle(theme.textTheme.titleLarge, title)),
              if (message != null) ...[
                const SizedBox(height: 10),
                Text(message!, textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                    height: 1.5,
                  )),
              ],
              if (action != null) ...[const SizedBox(height: 20), action!],
            ],
          ),
        ),
      ),
    );
  }
}
