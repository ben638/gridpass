// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'race_badge_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RaceBadgeModel _$RaceBadgeModelFromJson(Map<String, dynamic> json) =>
    RaceBadgeModel(
      id: json['id'] as String,
      qrPayload: json['qr_payload'] as String,
      grandPrixName: json['grand_prix_name'] as String,
      countryCode: json['country_code'] as String,
      accentColor: RaceBadgeModel._colorFromHex(json['accent_color'] as String),
    );
