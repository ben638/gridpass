part of 'pit_stop_bloc.dart';

sealed class PitStopState extends Equatable {
  const PitStopState();

  @override
  List<Object?> get props => [];
}

final class PitStopLoading extends PitStopState {
  const PitStopLoading();
}

final class PitStopReady extends PitStopState {
  final List<DriverTelemetryModel> telemetry;
  final int selectedDriverIndex;
  final int selectedLap;
  final int totalLaps;
  final PitStopSimulationResult? simulation;
  final double pitLossSeconds;
  static const maxLaps = 68;

  const PitStopReady({
    required this.telemetry,
    required this.selectedDriverIndex,
    required this.selectedLap,
    this.totalLaps = maxLaps,
    this.simulation,
    this.pitLossSeconds = 22
  });

  LapSnapshotModel? get currentSnapshot {
    if (telemetry.isEmpty) return null;
    final safeIndex = selectedDriverIndex.clamp(0, telemetry.length - 1);
    return telemetry[safeIndex].laps[selectedLap];
  }

  PitStopReady copyWith({
    List<DriverTelemetryModel>? telemetry,
    int? selectedDriverIndex,
    int? selectedLap,
    int? totalLaps,
    PitStopSimulationResult? simulation,
    double? pitLossSeconds
  }) {
    return PitStopReady(
      telemetry: telemetry ?? this.telemetry,
      selectedDriverIndex: selectedDriverIndex ?? this.selectedDriverIndex,
      selectedLap: selectedLap ?? this.selectedLap,
      totalLaps: totalLaps ?? this.totalLaps,
      simulation: simulation,
      pitLossSeconds: pitLossSeconds ?? this.pitLossSeconds
    );
  }

  @override
  List<Object?> get props => [
    telemetry,
    selectedDriverIndex,
    selectedLap,
    totalLaps,
    simulation,
    pitLossSeconds
  ];
}

final class PitStopError extends PitStopState {
  final String message;

  const PitStopError(this.message);

  @override
  List<Object?> get props => [message];
}
