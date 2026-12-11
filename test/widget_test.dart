import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hamrotole_app/main.dart';

void main() {
  testWidgets('Splash shows then goes to onboarding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(MyApp());

    // splash screen
    expect(find.text('CommunityVoice'), findsOneWidget);

    // wait for the 3 second timer
    await tester.pump(Duration(seconds: 3));
    await tester.pumpAndSettle();

    // onboarding screen
    expect(find.text('Welcome to CommunityVoice'), findsOneWidget);
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}
