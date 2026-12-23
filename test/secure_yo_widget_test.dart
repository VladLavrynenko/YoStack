import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yo_stack/core/services/app_preferences.dart';
import 'package:yo_stack/core/services/secure_yo_storage.dart';
import 'package:yo_stack/l10n/app_localizations.dart';
import 'package:yo_stack/view/yo_stack/secure_yo.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({
      'require_biometrics_secure_yo': false,
    });
  });

  Widget buildTestWidget(Widget child) {
    return MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    );
  }

  testWidgets('SecureYoView displays title and auto delete timer', (WidgetTester tester) async {
    final prefs = await AppPreferences.init();
    final storage = SecureYoStorage();

    await tester.pumpWidget(buildTestWidget(SecureYoView(prefs: prefs, storage: storage)));
    await tester.pumpAndSettle();

    expect(find.text('Secure Yo Stack'), findsOneWidget);
    expect(find.text('Auto-Delete Timer'), findsOneWidget);
    expect(find.text('Off (Never)'), findsOneWidget);
  });

  testWidgets('SecureYoView push and pop items', (WidgetTester tester) async {
    final prefs = await AppPreferences.init();
    final storage = SecureYoStorage();

    await tester.pumpWidget(buildTestWidget(SecureYoView(prefs: prefs, storage: storage)));
    await tester.pumpAndSettle();

    // Enter custom word
    await tester.enterText(find.byType(TextField), 'TopSecret');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Yo'));
    await tester.pumpAndSettle();

    expect(find.text('TopSecret'), findsOneWidget);
    expect(find.text('Stack Depth: 1'), findsOneWidget);

    // Pop item
    await tester.tap(find.widgetWithText(ElevatedButton, 'Pop'));
    await tester.pumpAndSettle();

    expect(find.text('TopSecret'), findsNothing);
    expect(find.text('Stack Depth: 0'), findsOneWidget);
  });
}
