import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @navScan.
  ///
  /// In fr, this message translates to:
  /// **'Scanner'**
  String get navScan;

  /// No description provided for @navPredict.
  ///
  /// In fr, this message translates to:
  /// **'Pronostics'**
  String get navPredict;

  /// No description provided for @navPitStop.
  ///
  /// In fr, this message translates to:
  /// **'Pit stop'**
  String get navPitStop;

  /// No description provided for @navQuiz.
  ///
  /// In fr, this message translates to:
  /// **'Quiz F1'**
  String get navQuiz;

  /// No description provided for @nextQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Question suivante'**
  String get nextQuestion;

  /// No description provided for @questionProgress.
  ///
  /// In fr, this message translates to:
  /// **'QUESTION {current} SUR {total}'**
  String questionProgress(int current, int total);

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retry;

  /// No description provided for @quizNoQuestions.
  ///
  /// In fr, this message translates to:
  /// **'Aucune question disponible.'**
  String get quizNoQuestions;

  /// No description provided for @quizTitleLine1.
  ///
  /// In fr, this message translates to:
  /// **'Teste ta'**
  String get quizTitleLine1;

  /// No description provided for @quizTitleHighlight.
  ///
  /// In fr, this message translates to:
  /// **'culture F1.'**
  String get quizTitleHighlight;

  /// No description provided for @quizStreak.
  ///
  /// In fr, this message translates to:
  /// **'SÉRIE'**
  String get quizStreak;

  /// No description provided for @predictTitleLine1.
  ///
  /// In fr, this message translates to:
  /// **'À toi de'**
  String get predictTitleLine1;

  /// No description provided for @predictTitleHighlight.
  ///
  /// In fr, this message translates to:
  /// **'jouer.'**
  String get predictTitleHighlight;

  /// No description provided for @predictRound.
  ///
  /// In fr, this message translates to:
  /// **'ROUND'**
  String get predictRound;

  /// No description provided for @predictSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Fais tes choix avant le départ de la course.'**
  String get predictSubtitle;

  /// No description provided for @predictRaceWinnerQuestion.
  ///
  /// In fr, this message translates to:
  /// **'QUI VA REMPORTER LA COURSE ?'**
  String get predictRaceWinnerQuestion;

  /// No description provided for @predictConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Pronostic enregistré'**
  String get predictConfirmed;

  /// No description provided for @predictConfirmAction.
  ///
  /// In fr, this message translates to:
  /// **'Valider mon choix'**
  String get predictConfirmAction;

  /// No description provided for @pitStopTitleLine1.
  ///
  /// In fr, this message translates to:
  /// **'Simule ton'**
  String get pitStopTitleLine1;

  /// No description provided for @pitStopTitleHighlight.
  ///
  /// In fr, this message translates to:
  /// **'pit stop.'**
  String get pitStopTitleHighlight;

  /// No description provided for @pitStopWeatherDry.
  ///
  /// In fr, this message translates to:
  /// **'SEC'**
  String get pitStopWeatherDry;

  /// No description provided for @pitStopSelectedDriver.
  ///
  /// In fr, this message translates to:
  /// **'PILOTE SÉLECTIONNÉ'**
  String get pitStopSelectedDriver;

  /// No description provided for @pitStopDnfBeforeLap.
  ///
  /// In fr, this message translates to:
  /// **'DNF · Abandon avant le tour {lap}'**
  String pitStopDnfBeforeLap(int lap);

  /// No description provided for @pitStopDriverStatus.
  ///
  /// In fr, this message translates to:
  /// **'P{position} · Pneu medium · {laps} tours'**
  String pitStopDriverStatus(int position, int laps);

  /// No description provided for @pitStopLapLabel.
  ///
  /// In fr, this message translates to:
  /// **'ARRÊT AU TOUR {lap}'**
  String pitStopLapLabel(int lap);

  /// No description provided for @pitStopWindowRisky.
  ///
  /// In fr, this message translates to:
  /// **'FENÊTRE RISQUÉE'**
  String get pitStopWindowRisky;

  /// No description provided for @pitStopWindowGood.
  ///
  /// In fr, this message translates to:
  /// **'BONNE FENÊTRE'**
  String get pitStopWindowGood;

  /// No description provided for @pitStopWindowLate.
  ///
  /// In fr, this message translates to:
  /// **'ARRÊT TARDIF'**
  String get pitStopWindowLate;

  /// No description provided for @pitStopTimeLabel.
  ///
  /// In fr, this message translates to:
  /// **'TEMPS STANDS'**
  String get pitStopTimeLabel;

  /// No description provided for @pitStopGapAheadLabel.
  ///
  /// In fr, this message translates to:
  /// **'ÉCART AVANT'**
  String get pitStopGapAheadLabel;

  /// No description provided for @pitStopTrafficLabel.
  ///
  /// In fr, this message translates to:
  /// **'TRAFIC'**
  String get pitStopTrafficLabel;

  /// No description provided for @pitStopTrafficLow.
  ///
  /// In fr, this message translates to:
  /// **'FAIBLE'**
  String get pitStopTrafficLow;

  /// No description provided for @pitStopTrafficHigh.
  ///
  /// In fr, this message translates to:
  /// **'FORT'**
  String get pitStopTrafficHigh;

  /// No description provided for @pitStopExitLabel.
  ///
  /// In fr, this message translates to:
  /// **'SORTIE'**
  String get pitStopExitLabel;

  /// No description provided for @pitStopProjectedExit.
  ///
  /// In fr, this message translates to:
  /// **'{driverName} ressortirait en P{position}.'**
  String pitStopProjectedExit(String driverName, int position);

  /// No description provided for @pitStopDriverOut.
  ///
  /// In fr, this message translates to:
  /// **'Pilote hors course'**
  String get pitStopDriverOut;

  /// No description provided for @pitStopCalculateExit.
  ///
  /// In fr, this message translates to:
  /// **'Calculer la sortie'**
  String get pitStopCalculateExit;

  /// No description provided for @scanTitleLine1.
  ///
  /// In fr, this message translates to:
  /// **'Scanne ton'**
  String get scanTitleLine1;

  /// No description provided for @scanTitleHighlight.
  ///
  /// In fr, this message translates to:
  /// **'Grand Prix.'**
  String get scanTitleHighlight;

  /// No description provided for @scanCameraError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur caméra : {code}'**
  String scanCameraError(String code);

  /// No description provided for @scanSeasonBadges.
  ///
  /// In fr, this message translates to:
  /// **'BADGES DE LA SAISON'**
  String get scanSeasonBadges;

  /// No description provided for @scanBadgesUnlockedCount.
  ///
  /// In fr, this message translates to:
  /// **'{unlocked}/{total} DÉBLOQUÉS'**
  String scanBadgesUnlockedCount(int unlocked, int total);

  /// No description provided for @scanBadgeUnlockedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Badge débloqué !'**
  String get scanBadgeUnlockedTitle;

  /// No description provided for @scanBadgeAlreadyUnlockedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Badge déjà acquis'**
  String get scanBadgeAlreadyUnlockedTitle;

  /// No description provided for @scanInvalidQrTitle.
  ///
  /// In fr, this message translates to:
  /// **'QR code non reconnu'**
  String get scanInvalidQrTitle;

  /// No description provided for @scanBadgeAlreadyUnlockedSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Tu possèdes déjà le badge {grandPrixName}.'**
  String scanBadgeAlreadyUnlockedSubtitle(String grandPrixName);

  /// No description provided for @scanInvalidQrSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Scanne un QR code officiel GridPass (ex: GRIDPASS:MONACO:2026).'**
  String get scanInvalidQrSubtitle;

  /// No description provided for @scanAnotherCode.
  ///
  /// In fr, this message translates to:
  /// **'Scanner un autre code'**
  String get scanAnotherCode;

  /// No description provided for @scanBadgeLocked.
  ///
  /// In fr, this message translates to:
  /// **'Verrouillé'**
  String get scanBadgeLocked;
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
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
