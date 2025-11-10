import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'config/router.dart';
import 'data/history_database.dart';
import 'repositories/exercise_repository.dart';
import 'repositories/flow_repository.dart';
import 'services/midi_player_service.dart';
import 'services/settings_service.dart';
import 'viewmodels/home_viewmodel.dart';
import 'viewmodels/player_viewmodel.dart';
import 'viewmodels/history_viewmodel.dart';
import 'viewmodels/settings_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize services
  final settingsService = SettingsService();
  await settingsService.initialize();

  final historyDatabase = HistoryDatabase();
  await historyDatabase.database; // Initialize database

  // Initialize repositories
  final exerciseRepository = ExerciseRepository();
  final flowRepository = FlowRepository();

  // Initialize MIDI player service
  final midiPlayerService = MidiPlayerService();

  runApp(
    VocalTrainerApp(
      settingsService: settingsService,
      historyDatabase: historyDatabase,
      exerciseRepository: exerciseRepository,
      flowRepository: flowRepository,
      midiPlayerService: midiPlayerService,
    ),
  );
}

class VocalTrainerApp extends StatelessWidget {
  final SettingsService settingsService;
  final HistoryDatabase historyDatabase;
  final ExerciseRepository exerciseRepository;
  final FlowRepository flowRepository;
  final MidiPlayerService midiPlayerService;

  const VocalTrainerApp({
    super.key,
    required this.settingsService,
    required this.historyDatabase,
    required this.exerciseRepository,
    required this.flowRepository,
    required this.midiPlayerService,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Provide services
        Provider<SettingsService>.value(value: settingsService),
        Provider<HistoryDatabase>.value(value: historyDatabase),
        Provider<ExerciseRepository>.value(value: exerciseRepository),
        Provider<FlowRepository>.value(value: flowRepository),
        Provider<MidiPlayerService>.value(value: midiPlayerService),

        // Provide ViewModels
        ChangeNotifierProvider(
          create: (context) => HomeViewModel(
            exerciseRepository: exerciseRepository,
            flowRepository: flowRepository,
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => PlayerViewModel(
            midiPlayer: midiPlayerService,
            settingsService: settingsService,
            historyDatabase: historyDatabase,
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => HistoryViewModel(
            historyDatabase: historyDatabase,
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => SettingsViewModel(
            settingsService: settingsService,
          ),
        ),
      ],
      child: Consumer<SettingsViewModel>(
        builder: (context, settingsViewModel, child) {
          final themeMode = settingsViewModel.themeMode;

          return MaterialApp.router(
            title: 'Vocal Trainer',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.deepPurple,
                brightness: Brightness.light,
              ),
              useMaterial3: true,
            ),
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.deepPurple,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
            ),
            themeMode: _getThemeMode(themeMode),
            routerConfig: router,
          );
        },
      ),
    );
  }

  ThemeMode _getThemeMode(String mode) {
    switch (mode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }
}
