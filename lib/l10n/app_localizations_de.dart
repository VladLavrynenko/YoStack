// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'YoStack';

  @override
  String get home => 'Startseite';

  @override
  String get settings => 'Einstellungen';

  @override
  String get quickControls => 'Schnellsteuerung';

  @override
  String get quickYo => 'Schnell Yo';

  @override
  String get secureYo => 'Sicheres Yo';

  @override
  String get inDevelopment => 'In Entwicklung';

  @override
  String get quickYoStack => 'Schnell Yo Stapel';

  @override
  String get secureYoStack => 'Sicheres Yo Stapel';

  @override
  String get autoDeleteTimer => 'Auto-Lösch-Timer';

  @override
  String get timerOff => 'Aus (Nie)';

  @override
  String get timer1Day => '1 Tag';

  @override
  String get timer1Week => '1 Woche';

  @override
  String get timer1Month => '1 Monat';

  @override
  String get timer1Year => '1 Jahr';

  @override
  String stackDepth(int depth) {
    return 'Stapelhöhe: $depth';
  }

  @override
  String get wordToPush => 'Wort zum Hinzufügen';

  @override
  String get defaultsToYo => 'Standard ist \"Yo\"';

  @override
  String get pushYo => 'Yo';

  @override
  String get pop => 'Entfernen';

  @override
  String get stackCopied => 'Stapel in die Zwischenablage kopiert!';

  @override
  String get copyStack => 'Stapel kopieren';

  @override
  String get shareStack => 'Stapel teilen';

  @override
  String get emptyStackHint =>
      'Stapel ist leer.\nFügen Sie ein Wort hinzu, um zu beginnen!';
}
