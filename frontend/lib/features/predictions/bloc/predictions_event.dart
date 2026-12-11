part of 'predictions_bloc.dart';

abstract class PredictionsEvent extends Equatable {
  const PredictionsEvent();

  @override
  List<Object?> get props => [];
}

class DriverSelected extends PredictionsEvent {
  final int index;

  const DriverSelected(this.index);

  @override
  List<Object?> get props => [index];
}

class PredictionConfirmed extends PredictionsEvent {
  const PredictionConfirmed();
}

class PredictionsDriversRequested extends PredictionsEvent {
  const PredictionsDriversRequested();
}
