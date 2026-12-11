// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navScan => 'Scanner';

  @override
  String get navPredict => 'Pronostics';

  @override
  String get navPitStop => 'Pit stop';

  @override
  String get navQuiz => 'Quiz F1';

  @override
  String get nextQuestion => 'Question suivante';

  @override
  String questionProgress(int current, int total) {
    return 'QUESTION $current SUR $total';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String get quizNoQuestions => 'Aucune question disponible.';

  @override
  String get quizTitleLine1 => 'Teste ta';

  @override
  String get quizTitleHighlight => 'culture F1.';

  @override
  String get quizStreak => 'SÉRIE';

  @override
  String get predictTitleLine1 => 'À toi de';

  @override
  String get predictTitleHighlight => 'jouer.';

  @override
  String get predictRound => 'ROUND';

  @override
  String get predictSubtitle => 'Fais tes choix avant le départ de la course.';

  @override
  String get predictRaceWinnerQuestion => 'QUI VA REMPORTER LA COURSE ?';

  @override
  String get predictConfirmed => 'Pronostic enregistré';

  @override
  String get predictConfirmAction => 'Valider mon choix';

  @override
  String get pitStopTitleLine1 => 'Simule ton';

  @override
  String get pitStopTitleHighlight => 'pit stop.';

  @override
  String get pitStopWeatherDry => 'SEC';

  @override
  String get pitStopSelectedDriver => 'PILOTE SÉLECTIONNÉ';

  @override
  String pitStopDnfBeforeLap(int lap) {
    return 'DNF · Abandon avant le tour $lap';
  }

  @override
  String pitStopDriverStatus(int position, int laps) {
    return 'P$position · Pneu medium · $laps tours';
  }

  @override
  String pitStopLapLabel(int lap) {
    return 'ARRÊT AU TOUR $lap';
  }

  @override
  String get pitStopWindowRisky => 'FENÊTRE RISQUÉE';

  @override
  String get pitStopWindowGood => 'BONNE FENÊTRE';

  @override
  String get pitStopWindowLate => 'ARRÊT TARDIF';

  @override
  String get pitStopTimeLabel => 'TEMPS STANDS';

  @override
  String get pitStopGapAheadLabel => 'ÉCART AVANT';

  @override
  String get pitStopTrafficLabel => 'TRAFIC';

  @override
  String get pitStopTrafficLow => 'FAIBLE';

  @override
  String get pitStopTrafficHigh => 'FORT';

  @override
  String get pitStopExitLabel => 'SORTIE';

  @override
  String pitStopProjectedExit(String driverName, int position) {
    return '$driverName ressortirait en P$position.';
  }

  @override
  String get pitStopDriverOut => 'Pilote hors course';

  @override
  String get pitStopCalculateExit => 'Calculer la sortie';

  @override
  String get scanTitleLine1 => 'Scanne ton';

  @override
  String get scanTitleHighlight => 'Grand Prix.';

  @override
  String scanCameraError(String code) {
    return 'Erreur caméra : $code';
  }

  @override
  String get scanSeasonBadges => 'BADGES DE LA SAISON';

  @override
  String scanBadgesUnlockedCount(int unlocked, int total) {
    return '$unlocked/$total DÉBLOQUÉS';
  }

  @override
  String get scanBadgeUnlockedTitle => 'Badge débloqué !';

  @override
  String get scanBadgeAlreadyUnlockedTitle => 'Badge déjà acquis';

  @override
  String get scanInvalidQrTitle => 'QR code non reconnu';

  @override
  String scanBadgeAlreadyUnlockedSubtitle(String grandPrixName) {
    return 'Tu possèdes déjà le badge $grandPrixName.';
  }

  @override
  String get scanInvalidQrSubtitle =>
      'Scanne un QR code officiel GridPass (ex: GRIDPASS:MONACO:2026).';

  @override
  String get scanAnotherCode => 'Scanner un autre code';

  @override
  String get scanBadgeLocked => 'Verrouillé';
}
