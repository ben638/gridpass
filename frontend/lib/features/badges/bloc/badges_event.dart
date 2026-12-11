part of 'badges_bloc.dart';

sealed class BadgesEvent extends Equatable {
  const BadgesEvent();

  @override
  List<Object?> get props => [];
}

final class BadgesRequested extends BadgesEvent {
  const BadgesRequested();
}

final class QrCodeScanned extends BadgesEvent {
  final String rawValue;

  const QrCodeScanned(this.rawValue);

  @override
  List<Object?> get props => [rawValue];
}

final class ScannerReset extends BadgesEvent {
  const ScannerReset();
}