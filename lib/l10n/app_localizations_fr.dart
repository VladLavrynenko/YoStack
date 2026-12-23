// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'YoStack';

  @override
  String get home => 'Accueil';

  @override
  String get settings => 'Paramètres';

  @override
  String get quickControls => 'Commandes Rapides';

  @override
  String get quickYo => 'Yo Rapide';

  @override
  String get secureYo => 'Yo Sécurisé';

  @override
  String get caveYo => 'Grotte Yos';

  @override
  String get inDevelopment => 'En développement';

  @override
  String get quickYoStack => 'Pile Yo Rapide';

  @override
  String get secureYoStack => 'Pile Yo Sécurisée';

  @override
  String get caveYoStack => 'Grotte Yos - Piles multiples';

  @override
  String get autoDeleteTimer => 'Minuteur de suppression';

  @override
  String get timerOff => 'Désactivé (Jamais)';

  @override
  String get timer1Day => '1 jour';

  @override
  String get timer1Week => '1 semaine';

  @override
  String get timer1Month => '1 mois';

  @override
  String get timer1Year => '1 an';

  @override
  String get addStack => 'Ajouter une pile';

  @override
  String get stackName => 'Nom de la pile';

  @override
  String get deleteStack => 'Supprimer la pile';

  @override
  String get confirmDeleteStack =>
      'Voulez-vous vraiment supprimer cette pile ?';

  @override
  String get biometricReason =>
      'Veuillez vous authentifier pour accéder à Yo Sécurisé';

  @override
  String get biometricReasonCave =>
      'Veuillez vous authentifier pour accéder à Grotte Yos';

  @override
  String get biometricAuthFailed => 'Échec de l\'authentification';

  @override
  String get biometricsSettingTitle => 'Verrouillage biométrique';

  @override
  String get biometricsCaveSettingTitle =>
      'Verrouillage biométrique pour Grotte Yos';

  @override
  String get timerOnlyEditableWhenEmpty =>
      'Le minuteur ne peut être modifié que si la pile est vide ou dans les Paramètres.';

  @override
  String get secureYoSettings => 'Paramètres Yo Sécurisé';

  @override
  String stackDepth(int depth) {
    return 'Profondeur de la pile : $depth';
  }

  @override
  String get wordToPush => 'Mot à ajouter';

  @override
  String get defaultsToYo => 'Par défaut \"Yo\"';

  @override
  String get pushYo => 'Yo';

  @override
  String get pop => 'Retirer';

  @override
  String get stackCopied => 'Pile copiée dans le presse-papiers !';

  @override
  String get copyStack => 'Copier la pile';

  @override
  String get shareStack => 'Partager la pile';

  @override
  String get emptyStackHint =>
      'La pile est vide.\nAjoutez un mot pour commencer !';
}
