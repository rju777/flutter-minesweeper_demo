import 'package:network_request/mine_sweeper/summary.dart';

//1. event:
abstract class MineSweeperEvent extends Equatable{
  const MineSweeperEvent();

  @override
  List<Object?> get props => [];
}

//  click grid -> open grid
class ClickGrid extends MineSweeperEvent{
  final int i;
  final int j;

  const ClickGrid({
    required this.i,
    required this.j
});

  @override
  List<Object?> get props => [i,j];
}

//  long press grid -> flag grid
class LongPressGrid extends MineSweeperEvent{
  final int i;
  final int j;

  const LongPressGrid({
    required this.i,
    required this.j
  });

  @override
  List<Object?> get props => [i,j];
}

//  reset game
class ResetGame extends MineSweeperEvent{}

//  start game
class StartGame extends MineSweeperEvent{}