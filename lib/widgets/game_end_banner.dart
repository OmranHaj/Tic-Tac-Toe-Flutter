import 'package:flutter/material.dart';
import '../bloc/game_state.dart';

class GameEndBanner extends StatelessWidget {
  final GameState state;
  final VoidCallback onDismiss;

  const GameEndBanner({
    super.key,
    required this.state,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    String message;
    Color backgroundColor;
    IconData icon;
    Color iconColor;

    if (state.winner != null) {
      final winnerText = state.winner == Player.x ? 'X' : 'O';
      message = '🎉 $winnerText Wins!';
      backgroundColor = state.winner == Player.x
          ? Colors.amber
          : Colors.blueAccent;
      icon = Icons.celebration;
      iconColor = Colors.white;
    } else {
      message = '🤝 It\'s a Draw!';
      backgroundColor = Colors.grey.shade700;
      icon = Icons.handshake;
      iconColor = Colors.white;
    }

    return Material(
      color: backgroundColor,
      elevation: 8,
      child: SafeArea(
        bottom: false,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: backgroundColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: iconColor,
                size: 32,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.close,
                  color: Colors.white,
                ),
                onPressed: onDismiss,
                tooltip: 'Dismiss',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

