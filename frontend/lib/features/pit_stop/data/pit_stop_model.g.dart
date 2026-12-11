// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pit_stop_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LapSnapshotModel _$LapSnapshotModelFromJson(Map<String, dynamic> json) =>
    LapSnapshotModel(
      position: (json['position'] as num).toInt(),
      gapToLeaderSeconds: (json['gap_to_leader_seconds'] as num).toDouble(),
    );

DriverTelemetryModel _$DriverTelemetryModelFromJson(
  Map<String, dynamic> json,
) => DriverTelemetryModel(
  driver: DriverModel.fromJson(json['driver'] as Map<String, dynamic>),
  laps: (json['laps'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(
      int.parse(k),
      LapSnapshotModel.fromJson(e as Map<String, dynamic>),
    ),
  ),
);
