import 'package:flutter/material.dart';

import '../models/recipe.dart';
import 'recipe_duration.dart';
import 'recipe_photo.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key, required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surface,
    borderRadius: BorderRadius.circular(4),
    clipBehavior: Clip.antiAlias,
    elevation: 2,
    shadowColor: const Color(0x33000000),
    child: LayoutBuilder(
      builder: (context, constraints) {
        final photoWidth = (constraints.maxWidth * 0.375).clamp(0.0, 148.0);

        return MergeSemantics(
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(minHeight: 136),
                padding: EdgeInsets.fromLTRB(photoWidth + 16, 16, 16, 16),
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      recipe.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    RecipeDuration(minutes: recipe.duration),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: photoWidth,
                child: RecipePhoto(source: recipe.photo),
              ),
            ],
          ),
        );
      },
    ),
  );
}
