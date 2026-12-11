part of 'predictions_bloc.dart';

class PredictionsState extends Equatable {
  final List<DriverModel> drivers;
  final int? selectedIndex;
  final bool isConfirmed;
  final bool isLoading;
  final String? error;

  const PredictionsState({
    this.drivers = const [],
    this.selectedIndex,
    this.isConfirmed = false,
    this.isLoading = false,
    this.error,
  });

  PredictionsState copyWith({
    List<DriverModel>? drivers,
    int? selectedIndex,
    bool? isConfirmed,
    bool? hasEarnedPoints,
    bool? isLoading,
    String? error,
  }) {
    return PredictionsState(
      drivers: drivers ?? this.drivers,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isConfirmed: isConfirmed ?? this.isConfirmed,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    drivers,
    selectedIndex,
    isConfirmed,
    isLoading,
    error
  ];
}
