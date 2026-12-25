import 'package:flutter/material.dart';

/// The dark card for the most important fact on a screen.
class HeroCard extends StatelessWidget {
  const HeroCard({super.key, required this.child});

  /// For labels and notes on the card. Main text is white.
  static const softText = Color(0xFFC9D3EA);

  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: const Color(0xFF17233F),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Padding(padding: const EdgeInsets.all(18), child: child),
  );
}
