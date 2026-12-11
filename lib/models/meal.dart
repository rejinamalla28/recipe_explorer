class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String category;
  final String area;
  final String instructions;
  final String youtubeUrl;
  final List<String> ingredients;

  const Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.youtubeUrl = '',
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    if (json['ingredients'] is List) {
      ingredients.addAll(
        (json['ingredients'] as List).map((item) => item.toString()),
      );
    } else {
      for (var i = 1; i <= 20; i++) {
        final name = json['strIngredient$i'];
        final measure = json['strMeasure$i'];
        if (name != null && name.toString().trim().isNotEmpty) {
          ingredients.add('${measure ?? ''} ${name.toString()}'.trim());
        }
      }
    }

    return Meal(
      id: json['idMeal']?.toString() ?? '',
      name: json['strMeal']?.toString() ?? '',
      thumbnail: json['strMealThumb']?.toString() ?? '',
      category: json['strCategory']?.toString() ?? '',
      area: json['strArea']?.toString() ?? '',
      instructions: json['strInstructions']?.toString() ?? '',
      youtubeUrl: json['strYoutube']?.toString() ?? '',
      ingredients: ingredients,
    );
  }

  Meal copyWith({
    String? category,
    String? area,
    String? instructions,
    String? youtubeUrl,
    List<String>? ingredients,
  }) {
    return Meal(
      id: id,
      name: name,
      thumbnail: thumbnail,
      category: category ?? this.category,
      area: area ?? this.area,
      instructions: instructions ?? this.instructions,
      youtubeUrl: youtubeUrl ?? this.youtubeUrl,
      ingredients: ingredients ?? this.ingredients,
    );
  }
}
