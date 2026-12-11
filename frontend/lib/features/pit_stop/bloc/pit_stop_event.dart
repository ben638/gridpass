part of 'pit_stop_bloc.dart';

sealed class PitStopEvent extends Equatable {
  const PitStopEvent();

  @override
  List<Object?> get props => [];
}

final class PitStopTelemetryRequested extends PitStopEvent {
  const PitStopTelemetryRequested();
}

final class PitStopDriverSelected extends PitStopEvent {
  final int driverIndex;

  const PitStopDriverSelected(this.driverIndex);

  @override
  List<Object?> get props => [driverIndex];
}

final class PitStopLapChanged extends PitStopEvent {
  final int lap;

  const PitStopLapChanged(this.lap);

  @override
  List<Object?> get props => [lap];
}

final class SimulationRun extends PitStopEvent {
  const SimulationRun();
}
