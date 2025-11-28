import 'package:get_it/get_it.dart';
import '../services/recipe_service.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerLazySingleton(() => RecipeService());
}
