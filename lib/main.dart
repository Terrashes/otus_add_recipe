import 'package:flutter/material.dart';

import 'src/data/recipe_manager.dart';
import 'src/models/recipe.dart';
import 'src/screens/recipes_page.dart';
import 'src/theme/app_theme.dart';

void main() {
  const recipeManager = RecipeManager();
  runApp(OtusFoodApp(recipes: recipeManager.getRecipes()));
}

class OtusFoodApp extends StatelessWidget {
  const OtusFoodApp({super.key, required this.recipes});

  final List<Recipe> recipes;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Otus Food',
    debugShowCheckedModeBanner: false,
    theme: appTheme,
    home: RecipesPage(recipes: recipes),
  );
}
