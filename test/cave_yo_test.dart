import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yo_stack/core/services/app_preferences.dart';
import 'package:yo_stack/core/services/cave_yo_storage.dart';
import 'package:yo_stack/l10n/app_localizations.dart';
import 'package:yo_stack/view/yo_stack/cave_yo.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('CaveYoStorage Tests', () {
    test('load initial default stacks', () async {
      SharedPreferences.setMockInitialValues({});
      final storage = await CaveYoStorage.init();
      final stacks = storage.loadStacks();

      expect(stacks.length, 3);
      expect(stacks[0].name, 'Work');
      expect(stacks[1].name, 'Personal');
      expect(stacks[2].name, 'Ideas');
    });

    test('add and save custom stack', () async {
      SharedPreferences.setMockInitialValues({});
      final storage = await CaveYoStorage.init();
      final stacks = storage.loadStacks();

      stacks.add(CaveYoStackModel(id: '4', name: 'Shopping', items: []));
      await storage.saveStacks(stacks);

      final reloaded = storage.loadStacks();
      expect(reloaded.length, 4);
      expect(reloaded.last.name, 'Shopping');
    });
  });

  group('CaveYoView Widget Tests', () {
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

    testWidgets('CaveYoView renders stacks slider and pushes items', (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({
        'require_biometrics_cave_yo': false,
      });
      final prefs = await AppPreferences.init();
      final storage = await CaveYoStorage.init();

      await tester.pumpWidget(buildTestWidget(CaveYoView(prefs: prefs, storage: storage)));
      await tester.pumpAndSettle();

      expect(find.text('Work'), findsWidgets);
      expect(find.text('Personal'), findsWidgets);
      expect(find.text('Ideas'), findsWidgets);

      // Push item into current stack
      await tester.enterText(find.byType(TextField), 'Project Meeting');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Yo'));
      await tester.pumpAndSettle();

      expect(find.text('Project Meeting'), findsOneWidget);
      expect(find.text('Stack Depth: 1'), findsOneWidget);
    });
  });
}
