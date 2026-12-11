import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

/// Saves favorite meals on the device with shared_preferences.
/// Data stays after the app is closed and opened again.
class FavoritesStorage {
  static const String _key = 'favorite_meals';

  /// All saved favorites, in the order they were added.
  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_key) ?? [];

    final meals = <Meal>[];
    for (final item in saved) {
      try {
        meals.add(Meal.fromJson(jsonDecode(item) as Map<String, dynamic>));
      } catch (_) {
        // Skip a damaged entry instead of crashing the app.
      }
    }
    return meals;
  }

  Future<bool> isFavorite(String mealId) async {
    final meals = await loadFavorites();
    return meals.any((meal) => meal.id == mealId);
  }

  /// Adds the meal if it is not saved yet, removes it if it is.
  /// Returns true when the meal is a favorite after this call.
  Future<bool> toggleFavorite(Meal meal) async {
    final meals = await loadFavorites();
    final wasFavorite = meals.any((m) => m.id == meal.id);

    if (wasFavorite) {
      meals.removeWhere((m) => m.id == meal.id);
    } else {
      meals.add(meal);
    }

    await _save(meals);
    return !wasFavorite;
  }

  Future<void> _save(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = meals.map((meal) => jsonEncode(meal.toJson())).toList();
    await prefs.setStringList(_key, encoded);
  }
}
