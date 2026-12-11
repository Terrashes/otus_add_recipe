import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/recipe_manager.dart';
import '../models/recipe.dart';
import '../widgets/recipe_card.dart';
import 'add_recipe_page.dart';

class RecipeCatalog extends StatefulWidget {
  const RecipeCatalog({super.key, required this.recipeManager});

  final RecipeManager recipeManager;

  @override
  State<RecipeCatalog> createState() => _RecipeCatalogState();
}

class _RecipeCatalogState extends State<RecipeCatalog> {
  final _scrollController = ScrollController();
  late Future<List<Recipe>> _recipes = widget.recipeManager.getRecipes();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant RecipeCatalog oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.recipeManager != oldWidget.recipeManager) {
      _recipes = widget.recipeManager.getRecipes();
    }
  }

  void _reload() {
    final recipes = widget.recipeManager.getRecipes();
    setState(() {
      _recipes = recipes;
    });
  }

  Future<void> _addRecipe() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (context) =>
            AddRecipePage(recipeManager: widget.recipeManager),
      ),
    );
    if (!mounted || saved != true) {
      return;
    }

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
    _reload();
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
        return RecipesPage(
          recipes: snapshot.data!,
          scrollController: _scrollController,
          onAddRecipe: _addRecipe,
        );
      }
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    },
  );
}

class RecipesPage extends StatelessWidget {
  const RecipesPage({
    super.key,
    required this.recipes,
    required this.scrollController,
    required this.onAddRecipe,
  });

  final List<Recipe> recipes;
  final ScrollController scrollController;
  final VoidCallback onAddRecipe;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.dark,
    child: Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        shape: const CircleBorder(),
        tooltip: 'Добавить рецепт',
        onPressed: onAddRecipe,
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: recipes.isEmpty
                ? const Center(child: Text('Рецептов пока нет'))
                : ListView.separated(
                    controller: scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 32, 16, 88),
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
