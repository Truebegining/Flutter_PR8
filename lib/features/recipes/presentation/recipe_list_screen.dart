import 'package:flutter/material.dart';
import '../../../core/providers/recipe_provider.dart';
import '../../../models/recipe.dart';
import 'add_recipe_screen.dart';
import 'recipe_detail_screen.dart';

class RecipeListScreen extends StatelessWidget {
  const RecipeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerState = RecipeProvider.of(context);
    final recipes = providerState.recipeService.recipes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои рецепты'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (ctx) => const AddRecipeScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return ListTile(
            title: Text(recipe.name),
            leading: Text(recipe.image, style: const TextStyle(fontSize: 24)),
            subtitle: Text(recipe.description),
            trailing: recipe.isCooked
                ? const Icon(Icons.check_circle, color: Colors.green)
                : null,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (ctx) => RecipeDetailScreen(recipe: recipe, index: index),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
