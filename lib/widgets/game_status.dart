import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:xo_game/bloc/game_bloc.dart';
import '../bloc/game_state.dart';

class GameStatus extends StatelessWidget {
  const GameStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameBloc, GameState>(
      builder: (context, state) {
        if (state.isGameOver) {
          if (state.winner != null) {
            return Text(
              '${state.winner == Player.x ? 'X' : 'O'} Wins!',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              ),
            );
          } else {
            return const Text(
              'It\'s a Draw!',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white70,
              ),
            );
          }
        } else {
          return Text(
            'Current Player: ${state.currentPlayer == Player.x ? 'X' : 'O'}',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: state.currentPlayer == Player.x ? Colors.amber : Colors.blueAccent,
            ),
          );
        }
      },
    );
  }
}

