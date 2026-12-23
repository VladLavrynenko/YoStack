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
  String get secureYo => 'Захищений Yo';

  @override
  String get caveYo => 'Печера Yos';

  @override
  String get inDevelopment => 'В розробці';

  @override
  String get quickYoStack => 'Стек Швидкого Yo';

  @override
  String get secureYoStack => 'Стек Захищеного Yo';

  @override
  String get caveYoStack => 'Печера Yos - Декілька стеків';

  @override
  String get autoDeleteTimer => 'Таймер автовидалення';

  @override
  String get timerOff => 'Вимкнено (Ніколи)';

  @override
  String get timer1Day => '1 день';

  @override
  String get timer1Week => '1 тиждень';

  @override
  String get timer1Month => '1 місяць';

  @override
  String get timer1Year => '1 рік';

  @override
  String get addStack => 'Додати стек';

  @override
  String get stackName => 'Назва стека';

  @override
  String get deleteStack => 'Видалити стек';

  @override
  String get confirmDeleteStack => 'Ви впевнені, що хочете видалити цей стек?';

  @override
  String get biometricReason =>
      'Пройдіть автентифікацію для доступу до Захищеного Yo';

  @override
  String get biometricReasonCave =>
      'Пройдіть автентифікацію для доступу до Печери Yos';

  @override
  String get biometricAuthFailed => 'Помилка автентифікації';

  @override
  String get biometricsSettingTitle => 'Біометричний захист';

  @override
  String get biometricsCaveSettingTitle =>
      'Біометричний захист для Печери Yos';

  @override
  String get timerOnlyEditableWhenEmpty =>
      'Таймер можна змінити лише тоді, коли стек порожній, або в Налаштуваннях.';

  @override
  String get secureYoSettings => 'Налаштування Захищеного Yo';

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
