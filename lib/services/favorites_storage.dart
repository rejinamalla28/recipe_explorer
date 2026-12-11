import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStorage {
  static const _key = 'favorite_meals';

  Future<List<Meal>> loadFavorites() async {
    final preferences = await SharedPreferences.getInstance();
    final rawMeals = preferences.getStringList(_key) ?? [];
    return rawMeals
        .map((raw) => Meal.fromJson(jsonDecode(raw) as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveFavorites(List<Meal> meals) async {
    final preferences = await SharedPreferences.getInstance();
    final rawMeals = meals
        .map((meal) => jsonEncode({
              'idMeal': meal.id,
              'strMeal': meal.name,
              'strMealThumb': meal.thumbnail,
              'strCategory': meal.category,
              'strArea': meal.area,
              'strInstructions': meal.instructions,
              'strYoutube': meal.youtubeUrl,
              'ingredients': meal.ingredients,
            }))
        .toList();
    await preferences.setStringList(_key, rawMeals);
  }
}
