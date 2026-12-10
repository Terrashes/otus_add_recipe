class Recipe {
  const Recipe({
    required this.id,
    required this.name,
    required this.duration,
    required this.photo,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) => Recipe(
    id: json['id'] as int,
    name: json['name'] as String,
    duration: json['duration'] as int,
    photo: json['photo'] as String,
  );

  final int id;
  final String name;

  /// Время приготовления в минутах.
  final int duration;

  /// URL изображения или путь к нему в assets.
  final String photo;
}
