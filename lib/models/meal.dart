/// A meal (recipe). Used for search results, category lists, the detail
/// screen and the saved favorites.
class Meal {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String thumbUrl;
  final String youtubeUrl;

  /// Each entry is ready to show, for example "3/4 cup soy sauce".
  final List<String> ingredients;

  const Meal({
    required this.id,
    required this.name,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.thumbUrl = '',
    this.youtubeUrl = '',
    this.ingredients = const [],
  });

  /// Reads a meal from TheMealDB JSON.
  ///
  /// filter.php only returns idMeal, strMeal and strMealThumb, so the other
  /// fields fall back to empty values.
  ///
  /// The API stores ingredients as 20 separate fields (strIngredient1 ...
  /// strIngredient20 with strMeasure1 ... strMeasure20). Favorites saved by
  /// this app store them as a single 'ingredients' list, which is read here
  /// too.
  factory Meal.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];

    if (json['ingredients'] is List) {
      for (final item in json['ingredients'] as List) {
        ingredients.add(item.toString());
      }
    } else {
      for (int i = 1; i <= 20; i++) {
        final name = _text(json['strIngredient$i']);
        final measure = _text(json['strMeasure$i']);
        if (name.isNotEmpty) {
          ingredients.add('$measure $name'.trim());
        }
      }
    }

    return Meal(
      id: _text(json['idMeal']),
      name: _text(json['strMeal']),
      category: _text(json['strCategory']),
      area: _text(json['strArea']),
      instructions: _text(json['strInstructions']),
      thumbUrl: _text(json['strMealThumb']),
      youtubeUrl: _text(json['strYoutube']),
      ingredients: ingredients,
    );
  }

  /// Saves the meal in a simple format that fromJson can read back.
  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strCategory': category,
      'strArea': area,
      'strInstructions': instructions,
      'strMealThumb': thumbUrl,
      'strYoutube': youtubeUrl,
      'ingredients': ingredients,
    };
  }

  /// Turns a JSON value into a trimmed string. Null becomes ''.
  static String _text(dynamic value) {
    if (value == null) return '';
    return value.toString().trim();
  }
}
