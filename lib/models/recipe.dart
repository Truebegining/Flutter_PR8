import 'ingredient.dart';

class Recipe {
  final String name;
  final String description;
  final String image;
  final List<Ingredient> ingredients;
  final bool isCooked;

  const Recipe({
    required this.name,
    required this.description,
    required this.image,
    required this.ingredients,
    this.isCooked = false,
  });

  Recipe copyWith({
    String? name,
    String? description,
    String? image,
    List<Ingredient>? ingredients,
    bool? isCooked,
  }) {
    return Recipe(
      name: name ?? this.name,
      description: description ?? this.description,
      image: image ?? this.image,
      ingredients: ingredients ?? this.ingredients,
      isCooked: isCooked ?? this.isCooked,
    );
  }
}
