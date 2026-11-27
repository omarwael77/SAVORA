
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipes_app/features/recipes/data/repo/recipes_repo.dart';
import 'package:recipes_app/features/recipes/presentation/cubit/recipes_state.dart';


class RecipeCubit extends Cubit<RecipeState> {
  final RecipeRepository _repository;

  RecipeCubit(this._repository) : super(RecipeInitial());

  // ! Get All Recipes
  Future<void> getRecipes() async {
    emit(RecipeLoading());

    try {
      final recipes = await _repository.getRecipes();

      emit(RecipeSuccess(recipes));
    } catch (e) {
      emit(RecipeError(e.toString()));
    }
  }

  // ! Search Recipes
  Future<void> searchRecipes(String query) async {
    emit(RecipeLoading());

    try {
      final recipes = await _repository.searchRecipes(query);

      emit(RecipeSuccess(recipes));
    } catch (e) {
      emit(RecipeError(e.toString()));
    }
  }

  // ! Get Recipe By ID
  Future<void> getRecipeById(int id) async {
    emit(RecipeLoading());

    try {
      final recipe = await _repository.getRecipeById(id);

      if (recipe != null) {
        emit(RecipeSuccess([recipe]));
      } else {
        emit( RecipeError('Recipe not found'));
      }
    } catch (e) {
      emit(RecipeError(e.toString()));
    }
  }

  // ! Get Recipes By Tag
  Future<void> getRecipesByTag(String tag) async {
    emit(RecipeLoading());

    try {
      final recipes = await _repository.getRecipesByTag(tag);

      emit(RecipeSuccess(recipes));
    } catch (e) {
      emit(RecipeError(e.toString()));
    }
  }
}
