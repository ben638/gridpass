// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DriverModel _$DriverModelFromJson(Map<String, dynamic> json) => DriverModel(
  initials: json['initials'] as String,
  name: json['name'] as String,
  team: json['team'] as String,
  number: (json['number'] as num).toInt(),
  color: DriverModel._colorFromHex(json['color'] as String),
);
