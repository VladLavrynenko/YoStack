// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'YoStack';

  @override
  String get home => 'Головна';

  @override
  String get settings => 'Налаштування';

  @override
  String get quickControls => 'Швидке управління';

  @override
  String get quickYo => 'Швидкий Yo';

  @override
  String get inDevelopment => 'В розробці';

  @override
  String get quickYoStack => 'Стек Швидкого Yo';

  @override
  String stackDepth(int depth) {
    return 'Глибина стека: $depth';
  }

  @override
  String get wordToPush => 'Слово для додавання';

  @override
  String get defaultsToYo => 'За замовчуванням \"Yo\"';

  @override
  String get pushYo => 'Yo';

  @override
  String get pop => 'Видалити';

  @override
  String get stackCopied => 'Стек скопійовано в буфер обміну!';

  @override
  String get copyStack => 'Копіювати стек';

  @override
  String get shareStack => 'Поділитися стеком';

  @override
  String get emptyStackHint => 'Стек порожній.\nДодайте слово, щоб почати!';
}
