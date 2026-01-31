import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/game_bloc.dart';
import 'bloc/game_event.dart';
import 'bloc/game_state.dart';
import 'widgets/game_board.dart';
import 'widgets/score_display.dart';
import 'widgets/game_status.dart';
import 'widgets/history_dialog.dart';
import 'widgets/game_end_banner.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize notification service
  await NotificationService().initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tic-Tac-Toe Game',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A1929), // Deep Ocean Blue
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (context) => GameBloc(),
        child: const GamePage(),
      ),
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  bool _showBanner = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<GameBloc, GameState>(
      listenWhen: (previous, current) =>
          !previous.isGameOver && current.isGameOver,
      listener: (context, state) {
        setState(() {
          _showBanner = true;
        });
      },
      child: BlocListener<GameBloc, GameState>(
        listenWhen: (previous, current) =>
            previous.isGameOver && !current.isGameOver,
        listener: (context, state) {
          setState(() {
            _showBanner = false;
          });
        },
        child: Scaffold(
          backgroundColor: const Color(0xFF0A1929), // Deep Ocean Blue
          appBar: AppBar(
            title: const Text(
              'Tic-Tac-Toe',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            backgroundColor: const Color(0xFF0A1929),
            elevation: 0,
            centerTitle: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.history, color: Colors.white),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => const HistoryDialog(),
                  );
                },
                tooltip: 'Game History',
              ),
            ],
          ),
          body: BlocBuilder<GameBloc, GameState>(
            builder: (context, state) {
              return Stack(
                children: [
                  SafeArea(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: 10),
                            const ScoreDisplay(),
                            const SizedBox(height: 20),
                            const GameStatus(),
                            const SizedBox(height: 20),
                            const GameBoard(),
                            const SizedBox(height: 20),
                            ElevatedButton.icon(
                              onPressed: () {
                                context.read<GameBloc>().add(const ResetGame());
                              },
                              icon: const Icon(Icons.refresh),
                              label: const Text(
                                'Reset Game',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.amber,
                                foregroundColor: const Color(0xFF0A1929),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 4,
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (_showBanner && state.isGameOver)
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: AnimatedSlide(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                        offset: _showBanner ? Offset.zero : const Offset(0, -1),
                        child: GameEndBanner(
                          state: state,
                          onDismiss: () {
                            setState(() {
                              _showBanner = false;
                            });
                          },
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
