
class RecipeModel {
  final int id;
  final String name;
  final List<String> ingredients;
  final List<String> instructions;
  final String image;
  final double rating;
  final int reviewCount;
  final int prepTimeMinutes;
  final int cookTimeMinutes;
  final int caloriesPerServing;
  final String cuisine;
  final String difficulty;
  final List<String> mealType;
  final List<String> tags;
  final int servings;

  RecipeModel({
    required this.id,
    required this.name,
    required this.ingredients,
    required this.instructions,
    required this.image,
    required this.rating,
    required this.reviewCount,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.caloriesPerServing,
    required this.cuisine,
    required this.difficulty,
    required this.mealType,
    required this.tags,
    required this.servings,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      ingredients: List<String>.from(json['ingredients'] ?? []),
      instructions: List<String>.from(json['instructions'] ?? []),
      image: json['image'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      prepTimeMinutes: json['prepTimeMinutes'] ?? 0,
      cookTimeMinutes: json['cookTimeMinutes'] ?? 0,
      caloriesPerServing: json['caloriesPerServing'] ?? 0,
      cuisine: json['cuisine'] ?? '',
      difficulty: json['difficulty'] ?? '',
      mealType: List<String>.from(json['mealType'] ?? []),
      tags: List<String>.from(json['tags'] ?? []),
      servings: json['servings'] ?? 0,
    );
  }
}
