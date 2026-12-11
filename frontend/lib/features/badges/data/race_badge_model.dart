import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

part 'race_badge_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class RaceBadgeModel extends Equatable {
  final String id;
  final String qrPayload;
  final String grandPrixName;
  final String countryCode;
  @JsonKey(fromJson: _colorFromHex)
  final Color accentColor;
  @JsonKey(includeFromJson: false)
  final bool isUnlocked;

  const RaceBadgeModel({
    required this.id,
    required this.qrPayload,
    required this.grandPrixName,
    required this.countryCode,
    required this.accentColor,
    this.isUnlocked = false,
  });

  static Color _colorFromHex(String hex) => Color(int.parse('FF${hex.replaceFirst('#', '')}', radix: 16));

  factory RaceBadgeModel.fromJson(Map<String, dynamic> json) => _$RaceBadgeModelFromJson(json);

  RaceBadgeModel copyWith({bool? isUnlocked}) {
    return RaceBadgeModel(
      id: id,
      qrPayload: qrPayload,
      grandPrixName: grandPrixName,
      countryCode: countryCode,
      accentColor: accentColor,
      isUnlocked: isUnlocked ?? this.isUnlocked,
    );
  }

  @override
  List<Object?> get props => [
    id,
    qrPayload,
    grandPrixName,
    countryCode,
    accentColor,
    isUnlocked,
  ];
}