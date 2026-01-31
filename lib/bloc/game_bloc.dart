import 'package:flutter_bloc/flutter_bloc.dart';
import 'game_event.dart';
import 'game_state.dart';
import '../services/game_history_service.dart';
import '../services/notification_service.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  final GameHistoryService _historyService = GameHistoryService();
  final NotificationService _notificationService = NotificationService();

  GameBloc() : super(GameState.initial()) {
    on<CellTapped>(_onCellTapped);
    on<ResetGame>(_onResetGame);
    on<LoadHistory>(_onLoadHistory);
    on<ClearHistory>(_onClearHistory);
  }

  void _onCellTapped(CellTapped event, Emitter<GameState> emit) {
    if (state.isGameOver || state.board[event.index] != Player.none) {
      return;
    }

    final newBoard = List<Player>.from(state.board);
    newBoard[event.index] = state.currentPlayer;

    final winnerResult = _checkWinner(newBoard);
    final isDraw = !winnerResult['hasWinner'] &&
        newBoard.every((cell) => cell != Player.none);

    if (winnerResult['hasWinner'] as bool) {
      final winner = winnerResult['winner'] as Player;
      final winningCells = winnerResult['winningCells'] as List<int>;
      final newXScore = winner == Player.x ? state.xScore + 1 : state.xScore;
      final newOScore = winner == Player.o ? state.oScore + 1 : state.oScore;

      // Save game result to history
      _historyService.saveGameResult(GameResult(
        winner: winner == Player.x ? 'X' : 'O',
        timestamp: DateTime.now(),
        xScore: newXScore,
        oScore: newOScore,
      ));

      // Show notification
      final winnerText = winner == Player.x ? 'X' : 'O';
      _notificationService.showGameEndNotification(
        title: '🎉 $winnerText Wins!',
        body: 'Final Score - X: $newXScore | O: $newOScore',
      );

      emit(state.copyWith(
        board: newBoard,
        winner: winner,
        winningCells: winningCells,
        isGameOver: true,
        xScore: newXScore,
        oScore: newOScore,
      ));
    } else if (isDraw) {
      // Save draw result to history
      _historyService.saveGameResult(GameResult(
        winner: 'Draw',
        timestamp: DateTime.now(),
        xScore: state.xScore,
        oScore: state.oScore,
      ));

      // Show notification
      _notificationService.showGameEndNotification(
        title: '🤝 It\'s a Draw!',
        body: 'Current Score - X: ${state.xScore} | O: ${state.oScore}',
      );

      emit(state.copyWith(
        board: newBoard,
        isGameOver: true,
      ));
    } else {
      emit(state.copyWith(
        board: newBoard,
        currentPlayer: state.currentPlayer == Player.x ? Player.o : Player.x,
      ));
    }
  }

  void _onResetGame(ResetGame event, Emitter<GameState> emit) {
    emit(GameState(
      board: const [
        Player.none,
        Player.none,
        Player.none,
        Player.none,
        Player.none,
        Player.none,
        Player.none,
        Player.none,
        Player.none,
      ],
      currentPlayer: Player.x,
      xScore: state.xScore,
      oScore: state.oScore,
      isGameOver: false,
    ));
  }

  void _onLoadHistory(LoadHistory event, Emitter<GameState> emit) {
    // History loading is handled in the UI layer
    // This event is just for triggering the load
  }

  void _onClearHistory(ClearHistory event, Emitter<GameState> emit) {
    _historyService.clearHistory();
  }

  Map<String, dynamic> _checkWinner(List<Player> board) {
    // Winning combinations (rows, columns, diagonals)
    const winningCombinations = [
      [0, 1, 2], // Row 1
      [3, 4, 5], // Row 2
      [6, 7, 8], // Row 3
      [0, 3, 6], // Column 1
      [1, 4, 7], // Column 2
      [2, 5, 8], // Column 3
      [0, 4, 8], // Diagonal 1
      [2, 4, 6], // Diagonal 2
    ];

    for (final combination in winningCombinations) {
      final first = board[combination[0]];
      if (first != Player.none &&
          first == board[combination[1]] &&
          first == board[combination[2]]) {
        return {
          'hasWinner': true,
          'winner': first,
          'winningCells': combination,
        };
      }
    }

    return {'hasWinner': false};
  }
}
