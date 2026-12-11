/// A meal category, for example "Seafood" or "Chicken".
/// Created from one item of the "categories" list in categories.php.
class Category {
  final String id;
  final String name;
  final String thumbUrl;
  final String description;

  const Category({
    required this.id,
    required this.name,
    required this.thumbUrl,
    required this.description,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: _text(json['idCategory']),
      name: _text(json['strCategory']),
      thumbUrl: _text(json['strCategoryThumb']),
      description: _text(json['strCategoryDescription']),
    );
  }

  /// Turns a JSON value into a trimmed string. Null becomes ''.
  static String _text(dynamic value) {
    if (value == null) return '';
    return value.toString().trim();
  }
}
