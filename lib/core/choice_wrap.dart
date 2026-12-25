import 'package:flutter/material.dart';

/// Lays out chips in rows with even spacing.
class ChoiceWrap extends StatelessWidget {
  const ChoiceWrap({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) =>
      Wrap(spacing: 8, runSpacing: 4, children: children);
}
