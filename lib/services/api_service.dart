import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe.dart';

class ApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Recipe>> getRecipes() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/search.php?s='));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data['meals'] != null) {
          return (data['meals'] as List).map((e) => Recipe.fromJson(e)).toList();
        }
      }
    } catch (e) {
      print('Error fetch data: $e');
    }
    return [];
  }

  Future<Recipe?> getRecipeDetail(String id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/lookup.php?i=$id'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data['meals'] != null && data['meals'].isNotEmpty) {
          return Recipe.fromJson(data['meals'][0]);
        }
      }
    } catch (e) {
      print('Error fetch detail resep: $e');
    }
    return null;
  }
}
