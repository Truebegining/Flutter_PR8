import 'package:flutter/material.dart';
import 'core/providers/recipe_provider.dart';
import 'features/recipes/presentation/recipe_list_screen.dart';

void main() {
  runApp(const CulinaryDiaryApp());
}

class CulinaryDiaryApp extends StatelessWidget {
  const CulinaryDiaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RecipeProvider(
      child: MaterialApp(
        title: 'Кулинарный дневник.',
        theme: ThemeData(
          primarySwatch: Colors.orange,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: const RecipeListScreen(),
      ),
    );
  }
}
