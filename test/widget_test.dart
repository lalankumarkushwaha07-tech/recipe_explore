import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/main.dart';

void main() {
  testWidgets('RecipeExplorerApp loads and shows main navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const RecipeExplorerApp());

    expect(find.text('Recipe Explorer'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
  });
}

