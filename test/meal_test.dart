import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/meal.dart';

void main() {
  test('Meal.fromJson collects only non-empty ingredients with measures', () {
    final meal = Meal.fromJson({
      'idMeal': '52772',
      'strMeal': 'Teriyaki Chicken Casserole',
      'strCategory': 'Chicken',
      'strArea': 'Japanese',
      'strInstructions': 'Preheat oven to 350 F.',
      'strMealThumb': '',
      'strYoutube': '',
      'strIngredient1': 'soy sauce',
      'strMeasure1': '3/4 cup',
      'strIngredient2': 'water',
      'strMeasure2': '1/2 cup',
      'strIngredient3': '',
      'strMeasure3': '',
      'strIngredient4': null,
      'strMeasure4': null,
    });

    expect(meal.id, '52772');
    expect(meal.ingredients, ['3/4 cup soy sauce', '1/2 cup water']);
  });

  test('Meal survives a save and load round trip', () {
    const original = Meal(
      id: '1',
      name: 'Test',
      ingredients: ['1 egg'],
    );

    final restored = Meal.fromJson(original.toJson());

    expect(restored.id, '1');
    expect(restored.name, 'Test');
    expect(restored.ingredients, ['1 egg']);
  });
}
