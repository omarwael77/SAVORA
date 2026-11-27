
import 'package:recipes_app/features/recipes/model/recipes_model.dart';

abstract class RecipeState {}

// Initial
class RecipeInitial extends RecipeState {}

// Loading
class RecipeLoading extends RecipeState {}

// Success
class RecipeSuccess extends RecipeState {
  final List<RecipeModel> recipes;

  RecipeSuccess(this.recipes);
}

// Error
class RecipeError extends RecipeState {
  final String message;

  RecipeError(this.message);
}