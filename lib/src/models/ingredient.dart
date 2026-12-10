class Ingredient {
  const Ingredient({
    required this.id,
    required this.name,
    required this.caloriesForUnit,
    required this.measureUnitId,
  });

  final int id;
  final String name;
  final double caloriesForUnit;
  final int measureUnitId;
}

class RecipeIngredient {
  const RecipeIngredient({required this.ingredientId, required this.count});

  factory RecipeIngredient.fromJson(Map<String, dynamic> json) =>
      RecipeIngredient(
        ingredientId: (json['ingredient'] as Map<String, dynamic>)['id'] as int,
        count: json['count'] as int,
      );

  final int ingredientId;
  final int count;

  Map<String, Object> toJson() => {
    'ingredient': {'id': ingredientId},
    'count': count,
  };
}
