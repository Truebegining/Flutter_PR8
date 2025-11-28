import 'package:flutter/material.dart';
import '../services/recipe_service.dart';

class RecipeProvider extends StatefulWidget {
  final Widget child;

  const RecipeProvider({super.key, required this.child});

  static RecipeProviderState of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<_RecipeInheritedWidget>();
    assert(result != null, 'No RecipeProvider found in context');
    return result!.data;
  }

  static RecipeProviderState read(BuildContext context) {
    final result = context.findAncestorWidgetOfExactType<_RecipeInheritedWidget>();
    assert(result != null, 'No RecipeProvider found in context');
    return result!.data;
  }

  @override
  RecipeProviderState createState() => RecipeProviderState();
}

class RecipeProviderState extends State<RecipeProvider> {
  final RecipeService recipeService = RecipeService();

  @override
  void initState() {
    super.initState();
    recipeService.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    recipeService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _RecipeInheritedWidget(
      data: this,
      child: widget.child,
    );
  }
}

class _RecipeInheritedWidget extends InheritedWidget {
  final RecipeProviderState data;

  const _RecipeInheritedWidget({required this.data, required super.child});

  @override
  bool updateShouldNotify(_RecipeInheritedWidget oldWidget) {
    return true;
  }
}
