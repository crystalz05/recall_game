sealed class GameState {}

class GameInitial extends GameState {}

class ShowingSequence extends GameState {
  final List<String> sequence;
  final int activeIndex;
  ShowingSequence({required this.sequence, required this.activeIndex});
}

class UserTurn extends GameState {
  final List<String> sequence;
  final int userStep;
  UserTurn({required this.sequence, this.userStep = 0});
}

class GameOver extends GameState {
  final int score;
  GameOver({required this.score});
}
