import 'package:network_request/mine_sweeper/summary.dart';

//2. state:
//base state:
class MineSweeperState extends Equatable{
  const MineSweeperState();

  @override
  List<Object?> get props => [];
}

//  state1:game init
class GameInit extends MineSweeperState{}

//  state2:game playing
class GamePlaying extends MineSweeperState{
  final List<List<Grid>> map;
  final bool isOver;
  final bool isWin;
  final int leftMines;

  const GamePlaying({
    required this.map,
    this.isOver=false,
    this.isWin=false,
    required this.leftMines
  });

  GamePlaying copyWith({
    List<List<Grid>> ? map,
    bool ? isOver,
    bool ? isWin,
    int ? leftMines
  }){
    return GamePlaying(
        map: map ?? this.map,
        isOver: isOver ?? this.isOver,
        isWin: isWin ?? this.isWin,
        leftMines: leftMines ?? this.leftMines
    );
  }

  @override
  List<Object?> get props => [map,isOver,isWin,leftMines];
}

//  state3: game over
class GameOver extends MineSweeperState{
  final List<List<Grid>> map;
  final List<int> boomsPos;
  final int gridSize;
  final bool isWin;

  GameOver({
    required this.gridSize,
    required List<List<Grid>> map,
    required this.boomsPos,
    required this.isWin
}): map=_copyMapWithBoomsOpen(map, boomsPos, gridSize);

  static List<List<Grid>> _copyMapWithBoomsOpen(
    List<List<Grid>> original,
      List<int> boomsPos,
      int gridSize
  ){

    final map=original.map((row){
      return row.map((grid){
        return grid.copyWith();
      }).toList();
    }).toList();

    for(int i=0;i<boomsPos.length;i++){
      int row=boomsPos[i] ~/ gridSize;
      int col=boomsPos[i] % gridSize;
      map[row][col].isClose=false;
    }

    return map;
  }

  @override
  List<Object?> get props => [map,isWin];
}