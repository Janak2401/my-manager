import 'package:flutter/material.dart';

import 'labels.dart';
import 'renewal.dart';

class TextBadge extends StatelessWidget {
  const TextBadge(this.text, {super.key, this.background, this.foreground});

  final String text;
  final Color? background;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: background ?? scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: foreground ?? scheme.onSecondaryContainer,
        ),
      ),
    );
  }
}

/// Green for active, amber for anything that needs a second look.
class StatusBadge extends StatelessWidget {
  const StatusBadge(this.status, {super.key});

  final SubscriptionStatus status;

  @override
  Widget build(BuildContext context) {
    final light = Theme.of(context).brightness == Brightness.light;
    const green = (Color(0xFFD5EFE6), Color(0xFF0A5247));
    const amber = (Color(0xFFFCEBCB), Color(0xFF6B4200));
    final (pale, deep) = status == SubscriptionStatus.active ? green : amber;
    return TextBadge(
      status.label,
      background: light ? pale : deep,
      foreground: light ? deep : pale,
    );
  }
}
