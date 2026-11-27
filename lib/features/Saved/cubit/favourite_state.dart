
import 'package:recipes_app/features/recipes/model/recipes_model.dart';

class FavoritesState {
  final List<RecipeModel> recipes;

  const FavoritesState({
    this.recipes = const [],
  });
}
