import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/recipe.dart';
import '../widgets/recipe_card.dart';

class RecipesPage extends StatelessWidget {
  const RecipesPage({super.key, required this.recipes});

  final List<Recipe> recipes;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.dark,
    child: Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: recipes.isEmpty
                ? const Center(child: Text('Рецептов пока нет'))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 32, 16, 24),
                    itemCount: recipes.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 24),
                    itemBuilder: (context, index) =>
                        RecipeCard(recipe: recipes[index]),
                  ),
          ),
        ),
      ),
    ),
  );
}
