import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gridpass/core/models/driver_model.dart';
import '../data/pit_stop_model.dart';
import '../data/pit_stop_repository.dart';

export '../data/pit_stop_model.dart';
export '../data/pit_stop_repository.dart';

part 'pit_stop_event.dart';
part 'pit_stop_state.dart';

class PitStopBloc extends Bloc<PitStopEvent, PitStopState> {
  final PitStopRepository _repository;

  PitStopBloc({required this._repository}) : super(const PitStopLoading()) {
    on<PitStopTelemetryRequested>(_onTelemetryRequested);
    on<PitStopDriverSelected>(_onDriverSelected);
    on<PitStopLapChanged>(_onLapChanged);
    on<SimulationRun>(_onSimulationRun);
  }

  Future<void> _onTelemetryRequested(PitStopTelemetryRequested event, Emitter<PitStopState> emit) async {
    emit(const PitStopLoading());
    try {
      final telemetry = await _repository.getTelemetry();
      const initialDriverIndex = 0;
      const initialLap = 24;

      emit(PitStopReady(
        telemetry: telemetry,
        selectedDriverIndex: initialDriverIndex,
        selectedLap: initialLap
      ));
    } catch (_) {
      emit(const PitStopError('Impossible de charger la télémétrie de course.'));
    }
  }

  void _onDriverSelected(PitStopDriverSelected event, Emitter<PitStopState> emit) {
    final current = state;
    if (current is! PitStopReady) return;

    emit(current.copyWith(selectedDriverIndex: event.driverIndex));
  }

  void _onLapChanged(PitStopLapChanged event, Emitter<PitStopState> emit) {
    final current = state;
    if (current is! PitStopReady) return;

    emit(current.copyWith(selectedLap: event.lap));
  }

  void _onSimulationRun(SimulationRun event, Emitter<PitStopState> emit) {
    final current = state;
    if (current is! PitStopReady) return;

    emit(current.copyWith(
      simulation: _simulate(
        telemetry: current.telemetry,
        driverIndex: current.selectedDriverIndex,
        lap: current.selectedLap,
        pitLossSeconds: current.pitLossSeconds
      )
    ));
  }

  PitStopSimulationResult? _simulate({
    required List<DriverTelemetryModel> telemetry,
    required int driverIndex,
    required int lap,
    required double pitLossSeconds
  }) {
    if (telemetry.isEmpty) return null;
    final target = telemetry[driverIndex];
    final targetSnapshot = target.laps[lap];
    if (targetSnapshot == null) return null;

    final virtualGap = targetSnapshot.gapToLeaderSeconds + pitLossSeconds;

    int carsAhead = 0;
    DriverModel? driverAhead;
    double closestAheadGap = double.negativeInfinity;

    DriverModel? driverBehind;
    double closestBehindGap = double.infinity;

    for (int i = 0; i < telemetry.length; i++) {
      if (i == driverIndex) continue;
      final otherSnapshot = telemetry[i].laps[lap];
      if (otherSnapshot == null) continue;

      final otherGap = otherSnapshot.gapToLeaderSeconds;
      if (otherGap < virtualGap) {
        carsAhead++;
        if (otherGap > closestAheadGap) {
          closestAheadGap = otherGap;
          driverAhead = telemetry[i].driver;
        }
      } else {
        if (otherGap < closestBehindGap) {
          closestBehindGap = otherGap;
          driverBehind = telemetry[i].driver;
        }
      }
    }

    final projectedPosition = carsAhead + 1;

    return PitStopSimulationResult(
      projectedPosition: projectedPosition,
      positionDelta: targetSnapshot.position - projectedPosition,
      pitLossSeconds: double.parse(pitLossSeconds.toStringAsFixed(3)),
      driverAhead: driverAhead,
      gapToAheadSeconds: driverAhead == null ? null : double.parse((virtualGap - closestAheadGap).toStringAsFixed(3)),
      driverBehind: driverBehind,
      marginToBehindSeconds: driverBehind == null ? null : double.parse((closestBehindGap - virtualGap).toStringAsFixed(3))
    );
  }
}
