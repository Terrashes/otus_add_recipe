import 'package:flutter/material.dart';

class RecipeDuration extends StatelessWidget {
  const RecipeDuration({super.key, required this.minutes});

  final int minutes;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;
    final durationText = [
      if (hours > 0) _quantity(hours, 'час', 'часа', 'часов'),
      if (remainingMinutes > 0 || hours == 0)
        _quantity(remainingMinutes, 'минута', 'минуты', 'минут'),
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

  String _quantity(int value, String one, String few, String many) {
    final word = switch ((value % 100, value % 10)) {
      (>= 11 && <= 14, _) => many,
      (_, 1) => one,
      (_, >= 2 && <= 4) => few,
      _ => many,
    };
    return '$value $word';
  }
}
