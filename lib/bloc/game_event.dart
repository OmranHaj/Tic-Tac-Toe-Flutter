import 'package:equatable/equatable.dart';

abstract class GameEvent extends Equatable {
  const GameEvent();

  @override
  List<Object> get props => [];
}

class CellTapped extends GameEvent {
  final int index;

  const CellTapped(this.index);

  @override
  List<Object> get props => [index];
}

class ResetGame extends GameEvent {
  const ResetGame();
}

class LoadHistory extends GameEvent {
  const LoadHistory();
}

class ClearHistory extends GameEvent {
  const ClearHistory();
}

