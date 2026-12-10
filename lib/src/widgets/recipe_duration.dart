import 'package:flutter/material.dart';

import '../core/quantity.dart';

class RecipeDuration extends StatelessWidget {
  const RecipeDuration({super.key, required this.minutes});

  final int minutes;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;
    final durationText = [
      if (hours > 0) quantity(hours, 'час', 'часа', 'часов'),
      if (remainingMinutes > 0 || hours == 0)
        quantity(remainingMinutes, 'минута', 'минуты', 'минут'),
    ].join(' ');

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.schedule, size: 17, color: theme.colorScheme.onSurface),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            durationText,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.secondary,
            ),
          ),
        ),
      ],
    );
  }
}
