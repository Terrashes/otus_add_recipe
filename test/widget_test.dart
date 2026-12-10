import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otus_recipe_page/main.dart';
import 'package:otus_recipe_page/src/data/recipe_manager.dart';
import 'package:otus_recipe_page/src/widgets/recipe_card.dart';

void main() {
  testWidgets('displays the local recipes in a scrollable list', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(428, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final recipes = const RecipeManager().getRecipes();
    await tester.pumpWidget(OtusFoodApp(recipes: recipes));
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
    await tester.pumpWidget(const OtusFoodApp(recipes: []));

    expect(find.text('Рецептов пока нет'), findsOneWidget);
    expect(find.byType(RecipeCard), findsNothing);
  });
}
