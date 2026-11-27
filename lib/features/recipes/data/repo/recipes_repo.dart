


import 'package:recipes_app/core/dio_clinet/diocleint.dart';
import 'package:recipes_app/features/recipes/model/recipes_model.dart';

class RecipeRepository {
  final DioClient _apiService;

  RecipeRepository(this._apiService);

  // ! Get All Recipes
  Future<List<RecipeModel>> getRecipes() async {
    try {
      final response = await _apiService.get('/recipes');

      final List recipesJson = response.data['recipes'] ?? [];

      final recipes = recipesJson
          .map((e) => RecipeModel.fromJson(e))
          .toList();

      return recipes;
    } catch (e) {
      print(e.toString());
      return [];
    }
  }

  // ! Search Recipes
  Future<List<RecipeModel>> searchRecipes(String query) async {
    try {
      final response = await _apiService.get(
        '/recipes/search',
        queryParameters: {'q': query},
      );

      final List recipesJson = response.data['recipes'] ?? [];

      final recipes = recipesJson
          .map((e) => RecipeModel.fromJson(e))
          .toList();

      return recipes;
    } catch (e) {
      print(e.toString());
      return [];
    }
  }

  // ! Get Recipe By ID
  Future<RecipeModel?> getRecipeById(int id) async {
    try {
      final response = await _apiService.get('/recipes/$id');

      return RecipeModel.fromJson(response.data);
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  // ! Get Recipes By Tag
  Future<List<RecipeModel>> getRecipesByTag(String tag) async {
    try {
      final response = await _apiService.get('/recipes/tag/$tag');

      final List recipesJson = response.data['recipes'] ?? [];

      final recipes = recipesJson
          .map((e) => RecipeModel.fromJson(e))
          .toList();

      return recipes;
    } catch (e) {
      print(e.toString());
      return [];
    }
  }

  // ! Get All Tags
  Future<List<String>> getAllTags() async {
    try {
      final response = await _apiService.get('/recipes/tags');

      return List<String>.from(response.data);
    } catch (e) {
      print(e.toString());
      return [];
    }
  }
}
