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
  String get caveYo => 'Cave Yos';

  @override
  String get inDevelopment => 'In development';

  @override
  String get quickYoStack => 'Quick Yo Stack';

  @override
  String get secureYoStack => 'Secure Yo Stack';

  @override
  String get caveYoStack => 'Cave Yos - Multiple Stacks';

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
  String get addStack => 'Add Stack';

  @override
  String get stackName => 'Stack Name';

  @override
  String get deleteStack => 'Delete Stack';

  @override
  String get confirmDeleteStack =>
      'Are you sure you want to delete this stack?';

  @override
  String get biometricReason => 'Please authenticate to access Secure Yo';

  @override
  String get biometricReasonCave => 'Please authenticate to access Cave Yos';

  @override
  String get biometricAuthFailed => 'Authentication failed';

  @override
  String get biometricsSettingTitle => 'Require Biometrics for Secure Yo';

  @override
  String get biometricsCaveSettingTitle => 'Require Biometrics for Cave Yos';

  @override
  String get timerOnlyEditableWhenEmpty =>
      'Timer can only be changed when stack is empty or in Settings.';

  @override
  String get secureYoSettings => 'Secure Yo Settings';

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
