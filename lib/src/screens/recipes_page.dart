import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/recipe_manager.dart';
import '../models/recipe.dart';
import '../widgets/recipe_card.dart';

class RecipeCatalog extends StatefulWidget {
  const RecipeCatalog({super.key, required this.recipeManager});

  final RecipeManager recipeManager;

  @override
  State<RecipeCatalog> createState() => _RecipeCatalogState();
}

class _RecipeCatalogState extends State<RecipeCatalog> {
  late Future<List<Recipe>> _recipes = widget.recipeManager.getRecipes();

  @override
  void didUpdateWidget(covariant RecipeCatalog oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.recipeManager != oldWidget.recipeManager) {
      _recipes = widget.recipeManager.getRecipes();
    }
  }

  void _reload() {
    setState(() => _recipes = widget.recipeManager.getRecipes());
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<List<Recipe>>(
    future: _recipes,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Не удалось загрузить рецепты'),
                TextButton(onPressed: _reload, child: const Text('Повторить')),
              ],
            ),
          ),
        );
      }
      if (snapshot.hasData) {
        return RecipesPage(recipes: snapshot.data!);
      }
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    },
  );
}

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
