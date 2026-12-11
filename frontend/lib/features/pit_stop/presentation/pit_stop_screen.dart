import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gridpass/l10n/app_localizations.dart';
import 'package:gridpass/core/theme/app_theme.dart';
import 'package:gridpass/core/widgets/loading_error_view.dart';
import '../bloc/pit_stop_bloc.dart';
import 'driver_selector.dart';

class PitStopScreen extends StatelessWidget {
  const PitStopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocBuilder<PitStopBloc, PitStopState>(
      builder: (context, state) {
        return LoadingErrorView(
          isLoading: state is PitStopLoading,
          error: state is PitStopError ? state.message : null,
          onRetry: () => context
            .read<PitStopBloc>()
            .add(const PitStopTelemetryRequested()),
          builder: (context) {
            final ready = state as PitStopReady;

            final safeIndex = ready.selectedDriverIndex.clamp(0, ready.telemetry.length - 1);
            final selectedTelemetry = ready.telemetry[safeIndex];
            final selectedDriver = selectedTelemetry.driver;
            final snapshot = ready.currentSnapshot;
            final sim = ready.simulation;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 32,
                          fontWeight: FontWeight.w900,
                          height: 1.1,
                          color: Colors.white
                      ),
                      children: [
                        TextSpan(text: '${l10n.pitStopTitleLine1}\n'),
                        TextSpan(text: l10n.pitStopTitleHighlight,
                            style: const TextStyle(
                                fontStyle: FontStyle.italic,
                                color: AppTheme.primaryRed
                            )
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  DriverSelector(
                    telemetry: ready.telemetry,
                    selectedIndex: safeIndex,
                    onSelected: (index) => context.read<PitStopBloc>().add(PitStopDriverSelected(index))
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppTheme.borderSubtle)
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(l10n.pitStopSelectedDriver, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
                                Text(selectedDriver.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                                if (snapshot == null)
                                  Text(l10n.pitStopDnfBeforeLap(ready.selectedLap), style: const TextStyle(fontSize: 12, color: AppTheme.primaryRed))
                              ],
                            ),
                            if (snapshot != null)
                              Text(
                                'P${snapshot.position}',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                  color: selectedDriver.color,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(l10n.pitStopLapLabel(ready.selectedLap), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
                            Text(
                              ready.selectedLap < 20 ? l10n.pitStopWindowRisky : ready.selectedLap < 50 ? l10n.pitStopWindowGood : l10n.pitStopWindowLate,
                              style: const TextStyle(color: AppTheme.primaryRed,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800
                              )
                            ),
                          ],
                        ),
                        Slider(
                          value: ready.selectedLap.toDouble(),
                          min: 2,
                          max: ready.totalLaps.toDouble(),
                          activeColor: AppTheme.primaryRed,
                          onChanged: (val) => context.read<PitStopBloc>().add(PitStopLapChanged(val.round()))
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _MetricBox(label: l10n.pitStopTimeLabel, value: '${ready.pitLossSeconds.toStringAsFixed(1)}s'),
                            _MetricBox(
                              label: l10n.pitStopGapAheadLabel,
                              value: snapshot == null ? '—' : '+${snapshot.gapToLeaderSeconds.toStringAsFixed(1)}s'
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (sim != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceElevated,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppTheme.successGreen)
                      ),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l10n.pitStopExitLabel, style: const TextStyle(
                                  fontSize: 10, color: AppTheme.textMuted)
                              ),
                              Text('P${sim.projectedPosition}',
                                  style: const TextStyle(fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                      color: AppTheme.successGreen
                                  )
                              ),
                            ],
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              l10n.pitStopProjectedExit(selectedDriver.name.split(' ').last, sim.projectedPosition),
                              style: const TextStyle(fontSize: 13)
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  ElevatedButton(
                    onPressed: snapshot == null ? null : () => context.read<PitStopBloc>().add(const SimulationRun()),
                    child: Text(snapshot == null ? l10n.pitStopDriverOut : l10n.pitStopCalculateExit)
                  ),
                ],
              ),
            );
          }
        );
      },
    );
  }
}

class _MetricBox extends StatelessWidget {
  final String label;
  final String value;
  const _MetricBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900))
      ],
    );
  }
}