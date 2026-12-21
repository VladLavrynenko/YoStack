import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yo_stack/core/services/app_preferences.dart';
import 'package:yo_stack/main.dart';

void main() {
  testWidgets('App loads home screen test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await AppPreferences.init();

    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp(prefs: prefs));
    await tester.pumpAndSettle();

    // Verify that the app title or main UI elements are present.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
