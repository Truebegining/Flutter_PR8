import 'package:flutter/material.dart';
import '../../../core/providers/recipe_provider.dart';
import '../../../models/recipe.dart';

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;
  final int index;

  const RecipeDetailScreen({super.key, required this.recipe, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(recipe.image, style: const TextStyle(fontSize: 60)),
            const SizedBox(height: 16),
            Text(recipe.name, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(recipe.description, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 24),
            Text('Ингредиенты:', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            if (recipe.ingredients.isEmpty)
              const Text('Ингредиенты не указаны')
            else
              for (var ingredient in recipe.ingredients)
                Text('• ${ingredient.toString()}'),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton(
                  onPressed: () {
                    RecipeProvider.read(context).recipeService.toggleCooked(index);
                    Navigator.of(context).pop();
                  },
                  child: Text(recipe.isCooked ? 'Не приготовлено' : 'Приготовлено'),
                ),
                ElevatedButton(
                   style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.error,
                    foregroundColor: Theme.of(context).colorScheme.onError,
                  ),
                  onPressed: () {
                    RecipeProvider.read(context).recipeService.deleteRecipe(index);
                    Navigator.of(context).pop();
                  },
                  child: const Text('Удалить'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
