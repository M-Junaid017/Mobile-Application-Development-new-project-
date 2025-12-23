import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_applicatio_project/main.dart';

void main() {
  testWidgets('Food Waste Reduction App loads successfully',
      (WidgetTester tester) async {

    // Build the app
    await tester.pumpWidget(const FoodWasteApp());

    // Verify splash screen text
    expect(find.text('Food Waste Reduction'), findsOneWidget);
  });
}
