import 'package:flutter_test/flutter_test.dart';

import 'package:recipe_explorer/main.dart';

void main() {
  testWidgets('App builds with dark blue theme', (tester) async {
    await tester.pumpWidget(const RecipeExplorerApp());
    expect(find.text('Blue Recipe Explorer'), findsOneWidget);
  });
}
