import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gridpass/l10n/app_localizations.dart';
import 'package:gridpass/core/theme/app_theme.dart';
import 'package:gridpass/core/widgets/loading_error_view.dart';
import '../bloc/predictions_bloc.dart';


class PredictScreen extends StatelessWidget {
  const PredictScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocBuilder<PredictionsBloc, PredictionsState>(
      builder: (context, state) {
        return LoadingErrorView(
            isLoading: state.isLoading,
            error: state.error,
            onRetry: () => context.read<PredictionsBloc>().add(const PredictionsDriversRequested()),
            builder: (context) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, height: 1.1, color: Colors.white),
                            children: [
                              TextSpan(text: '${l10n.predictTitleLine1}\n'),
                              TextSpan(
                                text: l10n.predictTitleHighlight,
                                style: const TextStyle(fontStyle: FontStyle.italic, color: AppTheme.primaryRed)
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppTheme.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppTheme.borderSubtle),
                          ),
                          child: Column(
                            children: [
                              Text(l10n.predictRound, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
                              const Text('08', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900))
                            ],
                          ),
                        ),
                      ],
                    ),
                    /*const SizedBox(height: 10),
                    Text(l10n.predictSubtitle, style: const TextStyle(color: AppTheme.textMuted, fontSize: 15)),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.borderSubtle)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.circle, size: 8, color: AppTheme.primaryRed),
                              const SizedBox(width: 8),
                              Text(l10n.predictClosesIn, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted, fontWeight: FontWeight.w700))
                            ],
                          ),
                          const Text('02 : 18 : 42', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1))
                        ],
                      ),
                    ),*/
                    const SizedBox(height: 22),
                    Text(l10n.predictRaceWinnerQuestion, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: AppTheme.textMuted)),
                    const SizedBox(height: 12),
                    ...List.generate(state.drivers.length, (index) {
                      final driver = state.drivers[index];
                      final isSelected = state.selectedIndex == index;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: InkWell(
                          onTap: () => context.read<PredictionsBloc>().add(DriverSelected(index)),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: isSelected ? AppTheme.surfaceElevated : AppTheme.surface,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isSelected ? AppTheme.primaryRed : AppTheme.borderSubtle,
                                width: isSelected ? 1.5 : 1
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(width: 4, height: 34, decoration: BoxDecoration(color: driver.color, borderRadius: BorderRadius.circular(2))),
                                const SizedBox(width: 12),
                                CircleAvatar(
                                  radius: 18,
                                  backgroundColor: driver.color.withValues(alpha: 0.18),
                                  child: Text(
                                    driver.initials,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w900,
                                      color: driver.color
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(driver.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                                      Text(driver.team, style: const TextStyle(color: AppTheme.textMuted, fontSize: 12))
                                    ],
                                  ),
                                ),
                                Text('${driver.number}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppTheme.textMuted)),
                                const SizedBox(width: 12),
                                Icon(
                                  isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                                  color: isSelected ? AppTheme.primaryRed : AppTheme.textMuted,
                                  size: 20
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: state.isConfirmed ? AppTheme.successGreen : AppTheme.primaryRed,
                          foregroundColor: Colors.white
                      ),
                      onPressed: () => context.read<PredictionsBloc>().add(const PredictionConfirmed()),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(state.isConfirmed ? Icons.check : Icons.arrow_forward, size: 18),
                          const SizedBox(width: 8),
                          Text(state.isConfirmed ? l10n.predictConfirmed : l10n.predictConfirmAction)
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
        );
      }
    );
  }
}
