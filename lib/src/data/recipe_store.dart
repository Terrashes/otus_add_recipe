import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/recipe.dart';

abstract interface class RecipeStore {
  Future<List<Recipe>> read();

  Future<void> write(List<Recipe> recipes);
}

class PreferencesRecipeStore implements RecipeStore {
  static const String _key = 'user_recipes';

  final _preferences = SharedPreferencesAsync();

  @override
  Future<List<Recipe>> read() async {
    final entries = await _preferences.getStringList(_key) ?? [];
    return entries
        .map(
          (entry) => Recipe.fromJson(jsonDecode(entry) as Map<String, dynamic>),
        )
        .toList();
  }

  @override
  Future<void> write(List<Recipe> recipes) => _preferences.setStringList(
    _key,
    recipes.map((recipe) => jsonEncode(recipe.toJson())).toList(),
  );
}
