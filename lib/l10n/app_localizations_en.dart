// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'YoStack';

  @override
  String get home => 'Home';

  @override
  String get settings => 'Settings';

  @override
  String get quickControls => 'Quick Controls';

  @override
  String get quickYo => 'Quick Yo';

  @override
  String get secureYo => 'Secure Yo';

  @override
  String get inDevelopment => 'In development';

  @override
  String get quickYoStack => 'Quick Yo Stack';

  @override
  String get secureYoStack => 'Secure Yo Stack';

  @override
  String get autoDeleteTimer => 'Auto-Delete Timer';

  @override
  String get timerOff => 'Off (Never)';

  @override
  String get timer1Day => '1 Day';

  @override
  String get timer1Week => '1 Week';

  @override
  String get timer1Month => '1 Month';

  @override
  String get timer1Year => '1 Year';

  @override
  String stackDepth(int depth) {
    return 'Stack Depth: $depth';
  }

  @override
  String get wordToPush => 'Word to push';

  @override
  String get defaultsToYo => 'Defaults to \"Yo\"';

  @override
  String get pushYo => 'Yo';

  @override
  String get pop => 'Pop';

  @override
  String get stackCopied => 'Stack copied to clipboard!';

  @override
  String get copyStack => 'Copy Stack';

  @override
  String get shareStack => 'Share Stack';

  @override
  String get emptyStackHint => 'Stack is empty.\nPush a word to start!';
}
