import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gridpass/core/models/driver_model.dart';
import 'package:gridpass/core/repository/drivers_repository.dart';

part 'predictions_event.dart';
part 'predictions_state.dart';

class PredictionsBloc extends Bloc<PredictionsEvent, PredictionsState> {
  final DriversRepository _driversRepository;

  PredictionsBloc({required this._driversRepository}) : super(const PredictionsState(isLoading: true)) {
    on<PredictionsDriversRequested>(_onDriversRequested);
    on<DriverSelected>(_onDriverSelected);
    on<PredictionConfirmed>(_onPredictionConfirmed);
  }

  Future<void> _onDriversRequested(PredictionsDriversRequested event, Emitter<PredictionsState> emit) async {
    emit(state.copyWith(isLoading: true));
    try {
      final drivers = await _driversRepository.getDrivers();
      final savedDriverNumber = await _driversRepository.getSavedPredictionDriverNumber();
      final savedIndex = savedDriverNumber == null ? -1 : drivers.indexWhere((d) => d.number == savedDriverNumber);
      emit(state.copyWith(drivers: drivers, selectedIndex: drivers.isEmpty ? null : (savedIndex != -1 ? savedIndex : 0), isConfirmed: savedIndex != -1, isLoading: false));
    } catch (_) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Impossible de charger la liste des pilotes.',
      ));
    }
  }

  void _onDriverSelected(DriverSelected event, Emitter<PredictionsState> emit) {
    emit(state.copyWith(
      selectedIndex: event.index,
      isConfirmed: false,
    ));
  }

  Future<void> _onPredictionConfirmed(PredictionConfirmed event, Emitter<PredictionsState> emit) async {
    final index = state.selectedIndex;
    if (index == null || index < 0 || index >= state.drivers.length) return;

    final driver = state.drivers[index];
    await _driversRepository.savePredictionDriverNumber(driver.number);

    emit(state.copyWith(isConfirmed: true));
  }
}