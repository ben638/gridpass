import 'package:flutter/material.dart';

import 'package:gridpass/l10n/app_localizations.dart';
import 'package:gridpass/core/theme/app_theme.dart';

class LoadingErrorView extends StatelessWidget {
  final bool isLoading;
  final String? error;
  final VoidCallback onRetry;
  final EdgeInsetsGeometry? loadingPadding;
  final WidgetBuilder builder;

  const LoadingErrorView({
    super.key,
    required this.isLoading,
    required this.error,
    required this.onRetry,
    required this.builder,
    this.loadingPadding,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      const loader = Center(child: CircularProgressIndicator(color: AppTheme.primaryRed));
      return loadingPadding != null ? Padding(padding: loadingPadding!, child: loader) : loader;
    }

    if (error != null) {
      final l10n = AppLocalizations.of(context);
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(error!, style: const TextStyle(color: AppTheme.textMuted)),
            const SizedBox(height: 12),
            TextButton(onPressed: onRetry, child: Text(l10n.retry)),
          ],
        ),
      );
    }

    return builder(context);
  }
}