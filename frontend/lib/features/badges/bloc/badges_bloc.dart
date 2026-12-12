import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gridpass/features/badges/data/race_badge_model.dart';

import '../data/badges_repository.dart';
export '../data/race_badge_model.dart';

part 'badges_event.dart';
part 'badges_state.dart';

class BadgesBloc extends Bloc<BadgesEvent, BadgesState> {
  final BadgesRepository _repository;

  BadgesBloc({required this._repository}) : super(const BadgesState(isLoading: true)) {
    on<BadgesRequested>(_onBadgesRequested);
    on<QrCodeScanned>(_onQrCodeScanned);
    on<ScannerReset>(_onScannerReset);
  }

  Future<void> _onBadgesRequested(BadgesRequested event, Emitter<BadgesState> emit) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final badges = await _repository.getBadges();
      emit(state.copyWith(badges: badges, isLoading: false));
    } catch (_) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Impossible de charger les badges.'
      ));
    }
  }

  Future<void> _onQrCodeScanned(QrCodeScanned event, Emitter<BadgesState> emit) async {
    if (state.status != ScanStatus.scanning || state.isLoading|| state.badges.isEmpty) return;

    final code = event.rawValue.trim().toUpperCase();
    final index = state.badges.indexWhere((b) => b.qrPayload.toUpperCase() == code);

    if (index == -1) {
      emit(state.copyWith(
        status: ScanStatus.invalid,
        clearLastBadge: true
      ));
      return;
    }

    final badge = state.badges[index];

    if (badge.isUnlocked) {
      emit(state.copyWith(
        status: ScanStatus.alreadyUnlocked,
        lastScannedBadge: badge
      ));
      return;
    }

    await _repository.saveUnlockedBadge(badge.id);

    final unlockedBadge = badge.copyWith(isUnlocked: true);
    final updatedList = List<RaceBadgeModel>.from(state.badges)..[index] = unlockedBadge;

    emit(state.copyWith(
      status: ScanStatus.unlocked,
      badges: updatedList,
      lastScannedBadge: unlockedBadge
    ));
  }

  void _onScannerReset(ScannerReset event, Emitter<BadgesState> emit) {
    emit(state.copyWith(
      status: ScanStatus.scanning,
      clearLastBadge: true
    ));
  }
}