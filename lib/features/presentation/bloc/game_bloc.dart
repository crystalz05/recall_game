import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recall_game/features/presentation/bloc/game_event.dart';
import 'package:recall_game/features/presentation/bloc/game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  final List<String> _allColors = ['red', 'blue', 'green', 'yellow'];
  GameBloc() : super(GameInitial()) {
    on<StartGame>(_onStartGame);
  }

  Future<void> _onStartGame(StartGame event, Emitter<GameState> emit) async {
    _targetSequence = [(_allColors..shuffle()).first];
    await _playSequence(emit);
  }
}
