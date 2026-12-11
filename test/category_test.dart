import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/category.dart';

void main() {
  test('Category.fromJson parses fields correctly', () {
    final category = Category.fromJson({
      'idCategory': '1',
      'strCategory': 'Beef',
      'strCategoryThumb': 'https://www.themealdb.com/images/category/beef.png',
      'strCategoryDescription': 'Beef is the culinary name for meat from cattle.',
    });

    expect(category.id, '1');
    expect(category.name, 'Beef');
    expect(category.thumbUrl, 'https://www.themealdb.com/images/category/beef.png');
    expect(category.description, 'Beef is the culinary name for meat from cattle.');
  });

  test('Category.fromJson handles null values gracefully', () {
    final category = Category.fromJson({
      'idCategory': null,
      'strCategory': null,
      'strCategoryThumb': null,
      'strCategoryDescription': null,
    });

    expect(category.id, '');
    expect(category.name, '');
    expect(category.thumbUrl, '');
    expect(category.description, '');
  });
}
