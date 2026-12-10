class RecipeStep {
  const RecipeStep({required this.name, required this.duration});

  factory RecipeStep.fromJson(Map<String, dynamic> json) => RecipeStep(
    name: json['name'] as String,
    duration: json['duration'] as int,
  );

  final String name;

  /// Время выполнения шага в секундах.
  final int duration;

  Map<String, Object> toJson() => {'name': name, 'duration': duration};
}
