import 'package:dio/dio.dart';
import 'package:flutter_winter_provider_api/model/recipe_response.dart';
import 'package:flutter_winter_provider_api/network/api_constants.dart';
import 'package:flutter_winter_provider_api/network/api_result.dart';
import 'package:flutter_winter_provider_api/network/dio_config.dart';

class ApiServices {
  ApiServices._();

  static final ApiServices instance = ApiServices._();

  Future<ApiResult<RecipeResponse>> fetchRecipe(String recipe) async {
    try {
      Response response = await DioConfig.getDio().get(
        ApiConstants.searchRecipesEndPoint,
        queryParameters: {'q': recipe},
      );
      if (response.statusCode == 200) {
        return Success(data: RecipeResponse.fromJson(response.data));
      } else {
        return Failure(response.statusMessage ?? 'Unable to fetch weather');
      }
    } catch (e) {
      return Failure(e.toString());
    }
  }
}
