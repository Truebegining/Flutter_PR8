import 'package:flutter/foundation.dart';
import '../../models/ingredient.dart';
import '../../models/recipe.dart';

class RecipeService extends ChangeNotifier {
  final List<Recipe> _recipes = [
    const Recipe(
      name: 'Карбонара',
      description: 'Классическая итальянская паста с беконом и яйцом.',
      image: '🍝',
      ingredients: [
        Ingredient(name: 'Спагетти', quantity: '200г'),
        Ingredient(name: 'Бекон', quantity: '100г'),
        Ingredient(name: 'Яйцо', quantity: '2 шт'),
        Ingredient(name: 'Сыр пармезан', quantity: '50г'),
      ],
    ),
    const Recipe(
      name: 'Греческий салат',
      description: 'Легкий и освежающий салат со свежими овощами и фетой.',
      image: '🥗',
      ingredients: [
        Ingredient(name: 'Огурец', quantity: '1 шт'),
        Ingredient(name: 'Помидор', quantity: '2 шт'),
        Ingredient(name: 'Сыр фета', quantity: '150г'),
        Ingredient(name: 'Оливки', quantity: '1/2 банки'),
      ],
    ),
  ];

  List<Recipe> get recipes => List.unmodifiable(_recipes);

  void addRecipe(Recipe recipe) {
    _recipes.add(recipe);
    notifyListeners();
  }

  void toggleCooked(int index) {
    if (index >= 0 && index < _recipes.length) {
      _recipes[index] = _recipes[index].copyWith(
        isCooked: !_recipes[index].isCooked,
      );
      notifyListeners();
    }
  }

  void deleteRecipe(int index) {
    if (index >= 0 && index < _recipes.length) {
      _recipes.removeAt(index);
      notifyListeners();
    }
  }
}
