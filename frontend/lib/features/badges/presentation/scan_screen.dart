import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gridpass/core/widgets/loading_error_view.dart';
import 'package:gridpass/l10n/app_localizations.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:gridpass/core/theme/app_theme.dart';
import '../bloc/badges_bloc.dart';


class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  late final MobileScannerController _cameraController;

  @override
  void initState() {
    super.initState();
    _cameraController = MobileScannerController(
      detectionSpeed: DetectionSpeed.normal,
      formats: const [BarcodeFormat.qrCode]
    );
  }

  @override
  void dispose() {
    _cameraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocBuilder<BadgesBloc, BadgesState>(
      builder: (context, state) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      height: 1.1,
                      color: Colors.white
                  ),
                  children: [
                    TextSpan(text: '${l10n.scanTitleLine1}\n'),
                    TextSpan(
                      text: l10n.scanTitleHighlight,
                      style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          color: AppTheme.primaryRed
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  height: 290,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    border: Border.all(
                      color: state.status == ScanStatus.unlocked ? AppTheme.successGreen : AppTheme.borderSubtle,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      MobileScanner(
                        controller: _cameraController,
                        errorBuilder: (context, error) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Text(
                                '${l10n.scanCameraError(error.errorCode.name)}\n${error.errorDetails?.message ?? ''}',
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: AppTheme.primaryRed, fontSize: 12)
                              ),
                            ),
                          );
                        },
                        onDetect: (capture) {
                          if (!mounted) return;
                          final bloc = context.read<BadgesBloc>();
                          for (final barcode in capture.barcodes) {
                            final value = barcode.rawValue;
                            if (value != null && value.isNotEmpty) {
                              bloc.add(QrCodeScanned(value));
                              break;
                            }
                          }
                        },
                      ),
                      Center(
                        child: Container(
                          width: 190,
                          height: 190,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppTheme.primaryRed.withValues(alpha: 0.85),
                              width: 2.5,
                            ),
                            borderRadius: BorderRadius.circular(18)
                          ),
                        ),
                      ),
                      if (state.status != ScanStatus.scanning) _ScanResultOverlay(state: state)
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.scanSeasonBadges,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textMuted
                    ),
                  ),
                  Text(
                    l10n.scanBadgesUnlockedCount(state.unlockedCount, state.badges.length),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.primaryRed
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              LoadingErrorView(
                isLoading: state.isLoading,
                error: state.error,
                loadingPadding: const EdgeInsets.symmetric(vertical: 24),
                onRetry: () => context.read<BadgesBloc>().add(const BadgesRequested()),
                builder: (context) {
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.badges.length,
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 220,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      mainAxisExtent: 110,
                    ),
                    itemBuilder: (context, index) {
                      return _BadgeCard(badge: state.badges[index]);
                    },
                  );
                },
              )
            ],
          ),
        );
      },
    );
  }
}

class _ScanResultOverlay extends StatelessWidget {
  final BadgesState state;

  const _ScanResultOverlay({required this.state});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final badge = state.lastScannedBadge;
    final bool isSuccess = state.status == ScanStatus.unlocked;
    final bool isAlreadyUnlocked = state.status == ScanStatus.alreadyUnlocked;

    final Color accent = isSuccess ? AppTheme.successGreen : isAlreadyUnlocked ? AppTheme.warningAmber : AppTheme.primaryRed;

    final String title = isSuccess ? l10n.scanBadgeUnlockedTitle : isAlreadyUnlocked ? l10n.scanBadgeAlreadyUnlockedTitle : l10n.scanInvalidQrTitle;

    final String subtitle = isSuccess && badge != null ? badge.grandPrixName : isAlreadyUnlocked && badge != null ? l10n.scanBadgeAlreadyUnlockedSubtitle(badge.grandPrixName) : l10n.scanInvalidQrSubtitle;

    return Container(
      color: Colors.black.withValues(alpha: 0.86),
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isSuccess ? Icons.verified : isAlreadyUnlocked ? Icons.info_outline : Icons.qr_code_scanner,
            color: accent,
            size: 44
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: accent
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Colors.white)
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.read<BadgesBloc>().add(const ScannerReset()),
            child: Text(l10n.scanAnotherCode)
          ),
        ],
      ),
    );
  }
}

class _BadgeCard extends StatelessWidget {
  final RaceBadgeModel badge;

  const _BadgeCard({required this.badge});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: badge.isUnlocked ? AppTheme.surfaceElevated : AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: badge.isUnlocked ? badge.accentColor : AppTheme.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: badge.isUnlocked ? badge.accentColor.withValues(alpha: 0.2) : Colors.white10,
                  borderRadius: BorderRadius.circular(6)
                ),
                child: Text(
                  badge.countryCode,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    color: badge.isUnlocked ? badge.accentColor : AppTheme.textMuted
                  ),
                ),
              ),
              Icon(
                badge.isUnlocked ? Icons.emoji_events : Icons.lock_outline,
                size: 18,
                color: badge.isUnlocked ? badge.accentColor : AppTheme.textMuted
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                badge.grandPrixName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: badge.isUnlocked ? Colors.white : AppTheme.textMuted
                ),
              ),
              Text(
                badge.isUnlocked ? "" : l10n.scanBadgeLocked,
                style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)
              ),
            ],
          ),
        ],
      ),
    );
  }
}