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
    final picked = category?.color;
    final color = picked == null ? scheme.surface : Color(picked);
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        iconFor(category?.icon),
        color: picked == null ? scheme.onSurfaceVariant : markOn(color),
        size: 22,
      ),
    );
  }
}

/// A flair's coloured dot. The outline keeps it visible on any background.
class FlairDot extends StatelessWidget {
  const FlairDot(this.flair, {super.key, this.radius = 5});

  final ListEntry flair;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    width: radius * 2,
    height: radius * 2,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Color(flair.color!),
      border: Border.all(color: Theme.of(context).colorScheme.outline),
    ),
  );
}
