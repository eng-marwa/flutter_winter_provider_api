import 'package:flutter/material.dart';
import 'package:flutter_winter_provider_api/model/recipe_response.dart';
import 'package:flutter_winter_provider_api/network/api_result.dart';
import 'package:flutter_winter_provider_api/network/api_services.dart';

class RecipeProvider extends ChangeNotifier {
  RecipeResponse? _recipeResponse;
  String? _error;
  bool isLoading = false;

  RecipeResponse? get recipeResponse => _recipeResponse;

  String? get error => _error;

  Future<void> fetchRecipe(String recipe) async {
    isLoading = true;
    notifyListeners();
    ApiResult result = await ApiServices.instance.fetchRecipe(recipe);
    if (result is Success) {
      _recipeResponse = result.data;
      isLoading = false;
      notifyListeners();
    } else if (result is Failure) {
      _error = result.error;
      isLoading = false;
    }
    notifyListeners();
  }
}
