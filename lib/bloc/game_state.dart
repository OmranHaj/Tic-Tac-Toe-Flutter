import 'package:equatable/equatable.dart';

enum Player { x, o, none }

class GameState extends Equatable {
  final List<Player> board;
  final Player currentPlayer;
  final Player? winner;
  final List<int>? winningCells;
  final int xScore;
  final int oScore;
  final bool isGameOver;

  const GameState({
    required this.board,
    required this.currentPlayer,
    this.winner,
    this.winningCells,
    required this.xScore,
    required this.oScore,
    required this.isGameOver,
  });

  factory GameState.initial() {
    return const GameState(
      board: [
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
      xScore: 0,
      oScore: 0,
      isGameOver: false,
    );
  }

  GameState copyWith({
    List<Player>? board,
    Player? currentPlayer,
    Player? winner,
    List<int>? winningCells,
    int? xScore,
    int? oScore,
    bool? isGameOver,
  }) {
    return GameState(
      board: board ?? this.board,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      winner: winner ?? this.winner,
      winningCells: winningCells ?? this.winningCells,
      xScore: xScore ?? this.xScore,
      oScore: oScore ?? this.oScore,
      isGameOver: isGameOver ?? this.isGameOver,
    );
  }

  @override
  List<Object?> get props => [
        board,
        currentPlayer,
        winner,
        winningCells,
        xScore,
        oScore,
        isGameOver,
      ];
}

