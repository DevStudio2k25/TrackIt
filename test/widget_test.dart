import 'package:flutter_test/flutter_test.dart';

import 'package:trackit/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TrackItApp());

    // Verify that the app loads
    expect(find.text('Hello Anni'), findsOneWidget);
  });
}
