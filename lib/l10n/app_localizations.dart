import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('fr'),
    Locale('it'),
    Locale('uk'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'YoStack'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @quickControls.
  ///
  /// In en, this message translates to:
  /// **'Quick Controls'**
  String get quickControls;

  /// No description provided for @quickYo.
  ///
  /// In en, this message translates to:
  /// **'Quick Yo'**
  String get quickYo;

  /// No description provided for @secureYo.
  ///
  /// In en, this message translates to:
  /// **'Secure Yo'**
  String get secureYo;

  /// No description provided for @caveYo.
  ///
  /// In en, this message translates to:
  /// **'Cave Yos'**
  String get caveYo;

  /// No description provided for @inDevelopment.
  ///
  /// In en, this message translates to:
  /// **'In development'**
  String get inDevelopment;

  /// No description provided for @quickYoStack.
  ///
  /// In en, this message translates to:
  /// **'Quick Yo Stack'**
  String get quickYoStack;

  /// No description provided for @secureYoStack.
  ///
  /// In en, this message translates to:
  /// **'Secure Yo Stack'**
  String get secureYoStack;

  /// No description provided for @caveYoStack.
  ///
  /// In en, this message translates to:
  /// **'Cave Yos - Multiple Stacks'**
  String get caveYoStack;

  /// No description provided for @autoDeleteTimer.
  ///
  /// In en, this message translates to:
  /// **'Auto-Delete Timer'**
  String get autoDeleteTimer;

  /// No description provided for @timerOff.
  ///
  /// In en, this message translates to:
  /// **'Off (Never)'**
  String get timerOff;

  /// No description provided for @timer1Day.
  ///
  /// In en, this message translates to:
  /// **'1 Day'**
  String get timer1Day;

  /// No description provided for @timer1Week.
  ///
  /// In en, this message translates to:
  /// **'1 Week'**
  String get timer1Week;

  /// No description provided for @timer1Month.
  ///
  /// In en, this message translates to:
  /// **'1 Month'**
  String get timer1Month;

  /// No description provided for @timer1Year.
  ///
  /// In en, this message translates to:
  /// **'1 Year'**
  String get timer1Year;

  /// No description provided for @addStack.
  ///
  /// In en, this message translates to:
  /// **'Add Stack'**
  String get addStack;

  /// No description provided for @stackName.
  ///
  /// In en, this message translates to:
  /// **'Stack Name'**
  String get stackName;

  /// No description provided for @deleteStack.
  ///
  /// In en, this message translates to:
  /// **'Delete Stack'**
  String get deleteStack;

  /// No description provided for @confirmDeleteStack.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this stack?'**
  String get confirmDeleteStack;

  /// No description provided for @biometricReason.
  ///
  /// In en, this message translates to:
  /// **'Please authenticate to access Secure Yo'**
  String get biometricReason;

  /// No description provided for @biometricAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed'**
  String get biometricAuthFailed;

  /// No description provided for @biometricsSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Require Biometrics for Secure Yo'**
  String get biometricsSettingTitle;

  /// No description provided for @biometricsCaveSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Require Biometrics for Cave Yos'**
  String get biometricsCaveSettingTitle;

  /// No description provided for @biometricReasonCave.
  ///
  /// In en, this message translates to:
  /// **'Please authenticate to access Cave Yos'**
  String get biometricReasonCave;

  /// No description provided for @timerOnlyEditableWhenEmpty.
  ///
  /// In en, this message translates to:
  /// **'Timer can only be changed when stack is empty or in Settings.'**
  String get timerOnlyEditableWhenEmpty;

  /// No description provided for @secureYoSettings.
  ///
  /// In en, this message translates to:
  /// **'Secure Yo Settings'**
  String get secureYoSettings;

  /// No description provided for @stackDepth.
  ///
  /// In en, this message translates to:
  /// **'Stack Depth: {depth}'**
  String stackDepth(int depth);

  /// No description provided for @wordToPush.
  ///
  /// In en, this message translates to:
  /// **'Word to push'**
  String get wordToPush;

  /// No description provided for @defaultsToYo.
  ///
  /// In en, this message translates to:
  /// **'Defaults to \"Yo\"'**
  String get defaultsToYo;

  /// No description provided for @pushYo.
  ///
  /// In en, this message translates to:
  /// **'Yo'**
  String get pushYo;

  /// No description provided for @pop.
  ///
  /// In en, this message translates to:
  /// **'Pop'**
  String get pop;

  /// No description provided for @stackCopied.
  ///
  /// In en, this message translates to:
  /// **'Stack copied to clipboard!'**
  String get stackCopied;

  /// No description provided for @copyStack.
  ///
  /// In en, this message translates to:
  /// **'Copy Stack'**
  String get copyStack;

  /// No description provided for @shareStack.
  ///
  /// In en, this message translates to:
  /// **'Share Stack'**
  String get shareStack;

  /// No description provided for @emptyStackHint.
  ///
  /// In en, this message translates to:
  /// **'Stack is empty.\nPush a word to start!'**
  String get emptyStackHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'fr', 'it', 'uk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
