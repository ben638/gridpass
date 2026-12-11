import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gridpass/features/badges/bloc/badges_bloc.dart';
import 'package:gridpass/features/badges/presentation/scan_screen.dart';
import 'package:gridpass/features/pit_stop/bloc/pit_stop_bloc.dart';
import 'package:gridpass/features/pit_stop/presentation/pit_stop_screen.dart';
import 'package:gridpass/features/predictions/bloc/predictions_bloc.dart';
import 'package:gridpass/features/predictions/presentation/predict_screen.dart';
import 'package:gridpass/features/quiz/bloc/quiz_bloc.dart';
import 'package:gridpass/features/quiz/data/quiz_repository.dart';
import 'package:gridpass/features/quiz/presentation/quiz_screen.dart';
import 'package:gridpass/l10n/app_localizations.dart';
import 'package:gridpass/core/api/dio_client.dart';
import 'package:gridpass/core/theme/app_theme.dart';
import 'package:gridpass/core/repository/drivers_repository.dart';
import 'package:gridpass/features/badges/data/badges_repository.dart';

final GoRouter _router = GoRouter(
  initialLocation: '/scan',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return NavBar(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/scan',
              builder: (context, state) => const ScanScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/predict',
              builder: (context, state) => const PredictScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/pit-stop',
              builder: (context, state) => const PitStopScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/quiz',
              builder: (context, state) => const QuizScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);


void main() {
  final dioClient = DioClient();
  final driversRepository = DriversRepository(dioClient);
  runApp(GridPassApp(dioClient: dioClient, driversRepository: driversRepository));
}

class GridPassApp extends StatelessWidget {
  final DioClient _dioClient;
  final DriversRepository _driversRepository;

  const GridPassApp({super.key, required this._dioClient, required this._driversRepository});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => PredictionsBloc(driversRepository: _driversRepository)..add(const PredictionsDriversRequested())),
          BlocProvider(create: (_) => QuizBloc(repository: QuizRepository(_dioClient))..add(const QuizQuestionsRequested())),
          BlocProvider(create: (_) => BadgesBloc(repository: BadgesRepository(_dioClient))..add(const BadgesRequested())),
          BlocProvider(create: (_) => PitStopBloc(repository: PitStopRepository(_dioClient))..add(const PitStopTelemetryRequested()))
        ],
        child: MaterialApp.router(
          //locale: const Locale('en'),
          title: 'GridPass',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          routerConfig: _router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          scrollBehavior: const MaterialScrollBehavior().copyWith(
            dragDevices: {
              PointerDeviceKind.touch,
              PointerDeviceKind.mouse,
              PointerDeviceKind.trackpad,
              PointerDeviceKind.stylus,
            },
          ),
        ),
    );
  }
}

class NavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const NavBar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppTheme.borderSubtle)),
        ),
        child: BottomNavigationBar(
          currentIndex: navigationShell.currentIndex,
          onTap: (index) => navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          ),
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppTheme.background,
          selectedItemColor: AppTheme.primaryRed,
          unselectedItemColor: AppTheme.textMuted,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.qr_code_scanner),
              label: l10n.navScan,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.emoji_events_outlined),
              label: l10n.navPredict,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.tire_repair),
              label: l10n.navPitStop,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.help_outline),
              label: l10n.navQuiz,
            ),
          ],
        ),
      ),
    );
  }
}
