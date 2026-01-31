import 'package:flutter/material.dart';
import '../bloc/game_state.dart';

class GameCell extends StatelessWidget {
  final Player player;
  final int index;
  final bool isWinningCell;
  final VoidCallback onTap;

  const GameCell({
    super.key,
    required this.player,
    required this.index,
    required this.isWinningCell,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isWinningCell
              ? Colors.amber.withOpacity(0.3)
              : Colors.white.withOpacity(0.1),
          border: Border.all(
            color: isWinningCell ? Colors.amber : Colors.white.withOpacity(0.3),
            width: isWinningCell ? 3 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: _buildPlayerSymbol(),
        ),
      ),
    );
  }

  Widget _buildPlayerSymbol() {
    if (player == Player.x) {
      return const Text(
        'X',
        style: TextStyle(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          color: Colors.amber,
        ),
      );
    } else if (player == Player.o) {
      return const Text(
        'O',
        style: TextStyle(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          color: Colors.blueAccent,
        ),
      );
    }
    return const SizedBox.shrink();
  }
}

