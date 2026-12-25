import 'package:flutter/material.dart';

import '../../core/looks.dart';
import '../../data/lists_store.dart';

/// A category's icon on a small tile.
class CategoryMark extends StatelessWidget {
  const CategoryMark(this.category, {super.key});

  /// Null for an uncategorised item.
  final ListEntry? category;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = category?.color;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        iconFor(category?.icon),
        color: color == null
            ? scheme.onSurfaceVariant
            : displayColor(context, color),
        size: 22,
      ),
    );
  }
}

/// A flair's coloured dot.
class FlairDot extends StatelessWidget {
  const FlairDot(this.flair, {super.key, this.radius = 4});

  final ListEntry flair;
  final double radius;

  @override
  Widget build(BuildContext context) => CircleAvatar(
    radius: radius,
    backgroundColor: displayColor(context, flair.color!),
  );
}
