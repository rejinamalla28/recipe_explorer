import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<MealCategory>> fetchCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories.php'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = data['categories'] as List<dynamic>? ?? [];
    return list
        .map((json) => MealCategory.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final response =
        await http.get(Uri.parse('$baseUrl/filter.php?c=$category'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load meals');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = data['meals'] as List<dynamic>? ?? [];
    return list
        .map((json) => Meal.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<Meal?> fetchMealDetail(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/lookup.php?i=$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load meal details');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = data['meals'] as List<dynamic>? ?? [];
    if (list.isEmpty) return null;
    return Meal.fromJson(list.first as Map<String, dynamic>);
  }

  Future<List<Meal>> searchMeals(String name) async {
    if (name.trim().isEmpty) return [];
    final response = await http
        .get(Uri.parse('$baseUrl/search.php?s=${Uri.encodeComponent(name)}'));
    if (response.statusCode != 200) {
      throw Exception('Failed to search meals');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = data['meals'] as List<dynamic>? ?? [];
    return list
        .map((json) => Meal.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<Meal?> fetchRandomMeal() async {
    final response = await http.get(Uri.parse('$baseUrl/random.php'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load a random meal');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = data['meals'] as List<dynamic>? ?? [];
    if (list.isEmpty) return null;
    return Meal.fromJson(list.first as Map<String, dynamic>);
  }
}
