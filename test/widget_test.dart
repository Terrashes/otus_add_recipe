import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otus_add_recipe/main.dart';
import 'package:otus_add_recipe/src/data/recipe_manager.dart';
import 'package:otus_add_recipe/src/data/recipe_store.dart';
import 'package:otus_add_recipe/src/models/recipe.dart';
import 'package:otus_add_recipe/src/widgets/recipe_card.dart';

void main() {
  testWidgets('displays the local recipes in a scrollable list', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(428, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final manager = RecipeManager(store: _MemoryRecipeStore());
    final recipes = await manager.getRecipes();
    await tester.pumpWidget(OtusFoodApp(recipeManager: manager));
    await tester.pumpAndSettle();

    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.text(recipes.first.name), findsOneWidget);
    expect(find.text('1 час 15 минут'), findsOneWidget);

    final lastRecipe = find.text(recipes.last.name).hitTestable();
    expect(lastRecipe, findsNothing);

    await tester.drag(find.byType(Scrollable), const Offset(0, -650));
    await tester.pumpAndSettle();

    expect(lastRecipe, findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows an empty state when no recipes are provided', (
    tester,
  ) async {
    final manager = RecipeManager(
      store: _MemoryRecipeStore(),
      initialRecipes: [],
    );
    await tester.pumpWidget(OtusFoodApp(recipeManager: manager));
    await tester.pumpAndSettle();

    expect(find.text('Рецептов пока нет'), findsOneWidget);
    expect(find.byType(RecipeCard), findsNothing);
  });
}

class _MemoryRecipeStore implements RecipeStore {
  List<Recipe> _recipes = [];

  @override
  Future<List<Recipe>> read() async => _recipes;

  @override
  Future<void> write(List<Recipe> recipes) async => _recipes = recipes;
}
