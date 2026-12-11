import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

/// An error with a message that can be shown to the user.
class ApiException implements Exception {
  final String message;

  const ApiException(this.message);

  @override
  String toString() => message;
}

/// Returns a message the user can read for any error.
String friendlyError(Object? error) {
  if (error is ApiException) return error.message;
  return 'Something went wrong. Please try again.';
}

/// All calls to TheMealDB are in this class. Widgets never build URLs.
class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';
  static const Duration _timeout = Duration(seconds: 15);

  final http.Client _client;

  MealApi({http.Client? client}) : _client = client ?? http.Client();

  /// All meal categories (Home screen).
  Future<List<Category>> fetchCategories() async {
    final data = await _getJson('categories.php');
    final list = (data['categories'] as List?) ?? [];
    return list
        .map((item) => Category.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Meals in one category, for example "Seafood" (Meal list screen).
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _getJson(
      'filter.php?c=${Uri.encodeQueryComponent(category)}',
    );
    return _parseMeals(data);
  }

  /// Meals whose name contains [query] (Search screen).
  Future<List<Meal>> searchMeals(String query) async {
    final data = await _getJson(
      'search.php?s=${Uri.encodeQueryComponent(query)}',
    );
    return _parseMeals(data);
  }

  /// Full details of one meal (Meal detail screen). Returns null if the
  /// API has no meal with this id.
  Future<Meal?> fetchMealDetail(String id) async {
    final data = await _getJson('lookup.php?i=${Uri.encodeQueryComponent(id)}');
    final meals = _parseMeals(data);
    return meals.isEmpty ? null : meals.first;
  }

  /// Sends a GET request and returns the decoded JSON object.
  /// Any network problem becomes an ApiException with a readable message.
  Future<Map<String, dynamic>> _getJson(String path) async {
    final response = await _fetch(Uri.parse('$baseUrl/$path'));

    if (response.statusCode != 200) {
      throw ApiException('Server error (${response.statusCode}). Please try again.');
    }

    try {
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Expected a JSON object');
      }
      return decoded;
    } catch (_) {
      throw const ApiException('Received unexpected data. Please try again.');
    }
  }

  Future<http.Response> _fetch(Uri uri) async {
    try {
      return await _client.get(uri).timeout(_timeout);
    } catch (_) {
      throw const ApiException(
        'No internet connection. Check your connection and try again.',
      );
    }
  }

  /// TheMealDB returns {"meals": null} when nothing matches, so check for
  /// null before using the list.
  List<Meal> _parseMeals(Map<String, dynamic> data) {
    final list = data['meals'];
    if (list is! List) return [];
    return list
        .map((item) => Meal.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
