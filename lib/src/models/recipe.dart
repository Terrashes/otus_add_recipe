import 'ingredient.dart';
import 'recipe_step.dart';

class Recipe {
  const Recipe({
    required this.id,
    required this.name,
    required this.duration,
    this.photo = '',
    this.ingredients = const [],
    this.steps = const [],
  });

  factory Recipe.fromJson(Map<String, dynamic> json) => Recipe(
    id: json['id'] as int,
    name: json['name'] as String,
    duration: json['duration'] as int,
    photo: json['photo'] as String? ?? '',
    ingredients: List<RecipeIngredient>.unmodifiable(
      (json['recipeIngredients'] as List<dynamic>? ?? [])
          .cast<Map<String, dynamic>>()
          .map(RecipeIngredient.fromJson),
    ),
    steps: List<RecipeStep>.unmodifiable(
      (json['steps'] as List<dynamic>? ?? []).cast<Map<String, dynamic>>().map(
        RecipeStep.fromJson,
      ),
    ),
  );

  final int id;
  final String name;

  /// Время приготовления в минутах.
  final int duration;

  /// URL изображения или путь к нему в assets.
  final String photo;

  final List<RecipeIngredient> ingredients;
  final List<RecipeStep> steps;

  Map<String, Object> toJson() => {
    'id': id,
    'name': name,
    'duration': duration,
    'photo': photo,
    'recipeIngredients': ingredients.map((item) => item.toJson()).toList(),
    'steps': steps.map((step) => step.toJson()).toList(),
  };
}
