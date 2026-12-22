import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe_model.dart';

class RecipeApi {
  Future<List<Recipe>> searchRecipes(String query) async {
    if (query.trim().isEmpty) {
      return [];
    }

    final uri = Uri.https(
      'www.themealdb.com',
      '/api/json/v1/1/search.php',
      {'s': query.trim()},
    );

    try {
      final response = await http.get(uri);

      if (response.statusCode != 200) {
        throw Exception(
          'Failed to load recipes: ${response.statusCode}',
        );
      }

      final Map<String, dynamic> data = jsonDecode(response.body);

      final meals = data['meals'];

      if (meals == null) {
        return [];
      }

      return (meals as List)
          .map(
            (meal) => Recipe.fromJson(
          meal as Map<String, dynamic>,
        ),
      )
          .toList();

    } on http.ClientException catch (e) {
      throw Exception('Network error: ${e.message}');
    } on FormatException catch (e) {
      throw FormatException('Invalid API response: ${e.message}');
    }
  }
}
