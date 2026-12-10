import 'dart:math' as math;

import '../models/ingredient.dart';
import '../models/measure_unit.dart';
import '../models/recipe.dart';
import '../models/recipe_step.dart';
import 'ingredient_catalog.dart';
import 'recipe_store.dart';

class RecipeManager {
  RecipeManager({
    required RecipeStore store,
    List<Recipe> initialRecipes = _recipes,
  }) : _store = store,
       _initialRecipes = List<Recipe>.unmodifiable(initialRecipes);

  final RecipeStore _store;
  final List<Recipe> _initialRecipes;
  Future<void> _pendingSave = Future<void>.value();

  static const _recipes = [
    Recipe(
      id: 1,
      name: 'Лосось в соусе терияки',
      duration: 45,
      photo: 'assets/images/salmon.jpg',
    ),
    Recipe(
      id: 2,
      name: 'Поке боул с сыром тофу',
      duration: 30,
      photo: 'assets/images/poke.jpg',
    ),
    Recipe(
      id: 3,
      name: 'Стейк из говядины по-грузински с кукурузой',
      duration: 75,
      photo: 'assets/images/steak.jpg',
    ),
    Recipe(
      id: 4,
      name: 'Тосты с голубикой и бананом',
      duration: 45,
      photo: 'assets/images/toast.jpg',
    ),
    Recipe(
      id: 5,
      name: 'Паста с морепродуктами',
      duration: 25,
      photo: 'assets/images/pasta.jpg',
    ),
    Recipe(
      id: 6,
      name: 'Бургер с двумя котлетами',
      duration: 60,
      photo: 'assets/images/burger.jpg',
    ),
    Recipe(
      id: 7,
      name: 'Пицца Маргарита домашняя',
      duration: 25,
      photo: 'assets/images/pizza.jpg',
    ),
  ];

  Future<List<Recipe>> getRecipes() async {
    await _pendingSave;
    return List<Recipe>.unmodifiable([
      ...await _store.read(),
      ..._initialRecipes,
    ]);
  }

  List<Ingredient> getIngredients() => ingredientCatalog;

  List<MeasureUnit> getMeasureUnits() => measureUnitCatalog;

  /// Сохраняет новые рецепты по очереди, чтобы каждый видел предыдущие записи.
  Future<void> saveRecipe({
    required String name,
    required List<RecipeIngredient> ingredients,
    required List<RecipeStep> steps,
  }) {
    final recipeIngredients = List<RecipeIngredient>.unmodifiable(ingredients);
    final recipeSteps = List<RecipeStep>.unmodifiable(steps);
    final operation = _pendingSave.then((_) async {
      final savedRecipes = await _store.read();
      final lastId = [
        ..._initialRecipes,
        ...savedRecipes,
      ].fold(0, (maxId, recipe) => math.max(maxId, recipe.id));
      final seconds = recipeSteps.fold(
        0,
        (total, step) => total + step.duration,
      );

      final recipe = Recipe(
        id: lastId + 1,
        name: name,
        duration: (seconds + 59) ~/ 60,
        ingredients: recipeIngredients,
        steps: recipeSteps,
      );
      await _store.write([recipe, ...savedRecipes]);
    });
    _pendingSave = operation.catchError((Object _) {});
    return operation;
  }
}
