import 'package:flutter/material.dart';

import 'src/data/recipe_manager.dart';
import 'src/data/recipe_store.dart';
import 'src/screens/recipes_page.dart';
import 'src/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final recipeManager = RecipeManager(store: PreferencesRecipeStore());
  runApp(OtusFoodApp(recipeManager: recipeManager));
}

class OtusFoodApp extends StatelessWidget {
  const OtusFoodApp({super.key, required this.recipeManager});

  final RecipeManager recipeManager;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Otus Food',
    debugShowCheckedModeBanner: false,
    theme: appTheme,
    home: RecipeCatalog(recipeManager: recipeManager),
  );
}
