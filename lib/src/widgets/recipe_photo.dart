import 'package:flutter/material.dart';

class RecipePhoto extends StatelessWidget {
  const RecipePhoto({super.key, required this.source});

  final String source;

  @override
  Widget build(BuildContext context) {
    final fallback = ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Center(child: Icon(Icons.restaurant_outlined)),
    );
    if (source.isEmpty) {
      return fallback;
    }
    final scheme = Uri.tryParse(source)?.scheme;

    return Image(
      image: switch (scheme) {
        'http' || 'https' => NetworkImage(source),
        _ => AssetImage(source),
      },
      fit: BoxFit.cover,
      excludeFromSemantics: true,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
}
