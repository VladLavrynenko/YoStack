// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'YoStack';

  @override
  String get home => 'Home';

  @override
  String get settings => 'Impostazioni';

  @override
  String get quickControls => 'Controlli Rapidi';

  @override
  String get quickYo => 'Yo Rapido';

  @override
  String get secureYo => 'Yo Sicuro';

  @override
  String get inDevelopment => 'In sviluppo';

  @override
  String get quickYoStack => 'Stack Yo Rapido';

  @override
  String get secureYoStack => 'Stack Yo Sicuro';

  @override
  String get autoDeleteTimer => 'Timer di eliminazione';

  @override
  String get timerOff => 'Disattivato (Mai)';

  @override
  String get timer1Day => '1 giorno';

  @override
  String get timer1Week => '1 settimana';

  @override
  String get timer1Month => '1 mese';

  @override
  String get timer1Year => '1 anno';

  @override
  String stackDepth(int depth) {
    return 'Profondità stack: $depth';
  }

  @override
  String get wordToPush => 'Parola da aggiungere';

  @override
  String get defaultsToYo => 'Predefinito \"Yo\"';

  @override
  String get pushYo => 'Yo';

  @override
  String get pop => 'Rimuovi';

  @override
  String get stackCopied => 'Stack copiato negli appunti!';

  @override
  String get copyStack => 'Copia Stack';

  @override
  String get shareStack => 'Condividi Stack';

  @override
  String get emptyStackHint =>
      'Lo stack è vuoto.\nAggiungi una parola per iniziare!';
}
