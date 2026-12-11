import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

part 'driver_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class DriverModel {
  final String initials;
  final String name;
  final String team;
  final int number;
  @JsonKey(fromJson: _colorFromHex)
  final Color color;

  const DriverModel({
    required this.initials,
    required this.name,
    required this.team,
    required this.number,
    required this.color,
  });

  factory DriverModel.fromJson(Map<String, dynamic> json) => _$DriverModelFromJson(json);

  static Color _colorFromHex(String hex) {
    final cleaned = hex.replaceFirst('#', '');
    final withAlpha = cleaned.length == 6 ? 'FF$cleaned' : cleaned;
    return Color(int.parse(withAlpha, radix: 16));
  }
}