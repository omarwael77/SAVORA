
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipes_app/features/Saved/cubit/favourite_state.dart';
import 'package:recipes_app/features/recipes/model/recipes_model.dart';


class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(const FavoritesState());

  void toggleFavorite(RecipeModel recipe) {
    final recipes = List<RecipeModel>.from(state.recipes);

    final isSaved = recipes.any((item) => item.id == recipe.id);

    if (isSaved) {
      recipes.removeWhere((item) => item.id == recipe.id);
    } else {
      recipes.add(recipe);
    }

    emit(FavoritesState(recipes: recipes));
  }

  bool isFavorite(int recipeId) {
    return state.recipes.any((item) => item.id == recipeId);
  }
}
