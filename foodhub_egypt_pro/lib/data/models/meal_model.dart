class MealModel {
  final String id;
  final String name;
  final String image;
  final String instructions;
  final String category; // ⭐ جديد

  MealModel({
    required this.id,
    required this.name,
    required this.image,
    required this.instructions,
    required this.category,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      image: json['strMealThumb'] ?? '',
      instructions: json['strInstructions'] ?? '',
      category: json['strCategory'] ?? 'Unknown', // ⭐ مهم
    );
  }
}