import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:gridpass/core/models/driver_model.dart';

part 'pit_stop_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class LapSnapshotModel extends Equatable {
    final int position;
    final double gapToLeaderSeconds;

    const LapSnapshotModel({
        required this.position,
        required this.gapToLeaderSeconds,
    });

    factory LapSnapshotModel.fromJson(Map<String, dynamic> json) => _$LapSnapshotModelFromJson(json);

    @override
    List<Object?> get props => [position, gapToLeaderSeconds];
}

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class DriverTelemetryModel extends Equatable {

    final DriverModel driver;
    final Map<int, LapSnapshotModel> laps;

    const DriverTelemetryModel({
        required this.driver,
        required this.laps
    });

    factory DriverTelemetryModel.fromJson(Map<String, dynamic> json) => _$DriverTelemetryModelFromJson(json);

    @override
    List<Object?> get props => [
        driver,
        laps
    ];
}

class PitStopSimulationResult extends Equatable {
    final int projectedPosition;
    final int positionDelta;
    final double pitLossSeconds;
    final DriverModel? driverAhead;
    final double? gapToAheadSeconds;
    final DriverModel? driverBehind;
    final double? marginToBehindSeconds;

    const PitStopSimulationResult({
        required this.projectedPosition,
        required this.positionDelta,
        required this.pitLossSeconds,
        this.driverAhead,
        this.gapToAheadSeconds,
        this.driverBehind,
        this.marginToBehindSeconds,
    });

    @override
    List<Object?> get props => [
        projectedPosition,
        positionDelta,
        pitLossSeconds,
        driverAhead,
        gapToAheadSeconds,
        driverBehind,
        marginToBehindSeconds,
    ];
}