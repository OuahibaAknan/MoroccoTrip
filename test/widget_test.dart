// Test simple de MarocTrip
// Il vérifie juste que l'application démarre
// et que le titre MarocTrip s'affiche.
import 'package:flutter_test/flutter_test.dart';
import 'package:maroc_trip/main.dart';

void main() {
  testWidgets('MarocTrip démarre', (WidgetTester tester) async {
    // On lance l'application
    await tester.pumpWidget(const MarocTripApp());

    // On vérifie que le titre MarocTrip est affiché
    expect(find.text('MarocTrip'), findsOneWidget);
  });
}