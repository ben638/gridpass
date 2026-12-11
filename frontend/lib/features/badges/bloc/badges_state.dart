part of 'badges_bloc.dart';

enum ScanStatus {
  scanning,
  unlocked,
  alreadyUnlocked,
  invalid,
}

class BadgesState extends Equatable {
  final ScanStatus status;
  final List<RaceBadgeModel> badges;
  final RaceBadgeModel? lastScannedBadge;
  final bool isLoading;
  final String? error;

  const BadgesState({
    this.status = ScanStatus.scanning,
    this.badges = const [],
    this.lastScannedBadge,
    this.isLoading = false,
    this.error,
  });

  int get unlockedCount => badges.where((b) => b.isUnlocked).length;

  BadgesState copyWith({
    ScanStatus? status,
    List<RaceBadgeModel>? badges,
    RaceBadgeModel? lastScannedBadge,
    bool clearLastBadge = false,
    bool? isLoading,
    String? error,
    bool clearError = false
  }) {
    return BadgesState(
      status: status ?? this.status,
      badges: badges ?? this.badges,
      lastScannedBadge: clearLastBadge ? null : (lastScannedBadge ?? this.lastScannedBadge),
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error)
    );
  }

  @override
  List<Object?> get props => [status, badges, lastScannedBadge, isLoading, error];
}
