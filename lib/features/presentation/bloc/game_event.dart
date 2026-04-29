sealed class GameEvent {}

class StartGame extends GameEvent {}

class CardPressed extends GameEvent {
  final String color;
  CardPressed({required this.color});
}

class _NextFlash extends GameEvent {}
