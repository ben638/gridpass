// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navScan => 'Scan';

  @override
  String get navPredict => 'Predictions';

  @override
  String get navPitStop => 'Pit stop';

  @override
  String get navQuiz => 'F1 Quiz';

  @override
  String get nextQuestion => 'Next question';

  @override
  String questionProgress(int current, int total) {
    return 'QUESTION $current OF $total';
  }

  @override
  String get retry => 'Retry';

  @override
  String get quizNoQuestions => 'No questions available.';

  @override
  String get quizTitleLine1 => 'Test your';

  @override
  String get quizTitleHighlight => 'F1 knowledge.';

  @override
  String get quizStreak => 'STREAK';

  @override
  String get predictTitleLine1 => 'Make your';

  @override
  String get predictTitleHighlight => 'pick.';

  @override
  String get predictRound => 'ROUND';

  @override
  String get predictSubtitle => 'Make your picks before race starts.';

  @override
  String get predictRaceWinnerQuestion => 'WHO WILL WIN THE RACE?';

  @override
  String get predictConfirmed => 'Prediction saved';

  @override
  String get predictConfirmAction => 'Confirm my pick';

  @override
  String get pitStopTitleLine1 => 'Simulate your';

  @override
  String get pitStopTitleHighlight => 'pit stop.';

  @override
  String get pitStopWeatherDry => 'DRY';

  @override
  String get pitStopSelectedDriver => 'SELECTED DRIVER';

  @override
  String pitStopDnfBeforeLap(int lap) {
    return 'DNF · Retired before lap $lap';
  }

  @override
  String pitStopDriverStatus(int position, int laps) {
    return 'P$position · Medium tyre · $laps laps';
  }

  @override
  String pitStopLapLabel(int lap) {
    return 'PIT ON LAP $lap';
  }

  @override
  String get pitStopWindowRisky => 'RISKY WINDOW';

  @override
  String get pitStopWindowGood => 'GOOD WINDOW';

  @override
  String get pitStopWindowLate => 'LATE STOP';

  @override
  String get pitStopTimeLabel => 'PIT TIME';

  @override
  String get pitStopGapAheadLabel => 'GAP AHEAD';

  @override
  String get pitStopTrafficLabel => 'TRAFFIC';

  @override
  String get pitStopTrafficLow => 'LOW';

  @override
  String get pitStopTrafficHigh => 'HIGH';

  @override
  String get pitStopExitLabel => 'EXIT';

  @override
  String pitStopProjectedExit(String driverName, int position) {
    return '$driverName would rejoin in P$position.';
  }

  @override
  String get pitStopDriverOut => 'Driver retired';

  @override
  String get pitStopCalculateExit => 'Calculate exit';

  @override
  String get scanTitleLine1 => 'Scan your';

  @override
  String get scanTitleHighlight => 'Grand Prix.';

  @override
  String scanCameraError(String code) {
    return 'Camera error: $code';
  }

  @override
  String get scanSeasonBadges => 'SEASON BADGES';

  @override
  String scanBadgesUnlockedCount(int unlocked, int total) {
    return '$unlocked/$total UNLOCKED';
  }

  @override
  String get scanBadgeUnlockedTitle => 'Badge unlocked!';

  @override
  String get scanBadgeAlreadyUnlockedTitle => 'Badge already owned';

  @override
  String get scanInvalidQrTitle => 'Unrecognized QR code';

  @override
  String scanBadgeAlreadyUnlockedSubtitle(String grandPrixName) {
    return 'You already own the $grandPrixName badge.';
  }

  @override
  String get scanInvalidQrSubtitle =>
      'Scan an official GridPass QR code (e.g. GRIDPASS:MONACO:2026).';

  @override
  String get scanAnotherCode => 'Scan another code';

  @override
  String get scanBadgeLocked => 'Locked';
}
