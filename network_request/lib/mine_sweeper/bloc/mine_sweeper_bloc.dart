import 'package:network_request/mine_sweeper/summary.dart';

class MineSweeperBloc extends Bloc<MineSweeperEvent,MineSweeperState>{
  final int gridSize;
  final int booms;
  late MineSweeper mineSweeper;

  MineSweeperBloc({
    required this.gridSize,
    required this.booms
}):super( GameInit()){
    mineSweeper=MineSweeper(
        booms: booms,
        gridSize: gridSize
    );

    on<StartGame>(_startGame);
    on<ClickGrid>(_clickGrid);
    on<LongPressGrid>(_longPressGrid);
    on<ResetGame>(_resetGame);
  }

  //click grid
  Future<void> _clickGrid(ClickGrid event, Emitter<MineSweeperState> emit)async{
    //state is init:
    if(state is GameInit){
      final map=_copyMap(mineSweeper.map);
      emit(GamePlaying(
          map: map,
          leftMines: booms
      ));
    }

    //state is playing:
    if(state is GamePlaying){
      final curState=state as GamePlaying;
      final map=_copyMap(curState.map);
      final grid=map[event.i][event.j];

      // //emit game over state
      // if(curState.isOver) {
      //   print("game over :${curState.isWin?" you win!":" you lose!"}");
      //   emit(GameOver(
      //     gridSize: gridSize,
      //     map: map,
      //     boomsPos: mineSweeper.boomsPos,
      //     isWin: curState.isWin
      //   ));
      //   return;
      // }

      //no result operation situation
      if(grid.isFlag) {
        print("grid is flagging ,can't be clicked.");
        return;
      }
      if(!grid.isClose){
        print("grid have been opened.");
        return;
      }

      //click grid
      bool isWin=false;
      bool isOver=false;
      if(grid.gridType==GridType.booms){
        map[event.i][event.j]=grid.copyWith(
          isClose: false
        );
        emit(
          GameOver(
            gridSize: gridSize,
            map: map,
            isWin: false,
            boomsPos: mineSweeper.boomsPos
          )
        );
        return;
      }
      else if(grid.aroundNum==0){
        map[event.i][event.j]=grid.copyWith(
            isClose: false
        );
        _openAround(map,grid);
      }
      else{
        map[event.i][event.j]=grid.copyWith(
            isClose: false
        );
      }

      if(_winGame(map)){
        isWin=true;
        isOver=true;
        emit(GameOver(
            gridSize: gridSize,
          map: curState.map,
          boomsPos: mineSweeper.boomsPos,
          isWin: true
        ));
      }
      else{
        emit(curState.copyWith(
            map: map,
            isWin: isWin,
            isOver: isOver
        ));
      }
    }

    //state is over:
    if(state is GameOver){
      return;
    }
  }

  //long press grid
  Future<void> _longPressGrid(LongPressGrid event, Emitter<MineSweeperState> emit)async {
    //state is init:
    if(state is GameInit){
      final map=_copyMap(mineSweeper.map);
      emit(GamePlaying(
          map: map,
          leftMines: booms
      ));
    }

    //state is playing:
    if(state is GamePlaying){
      final curState=state as GamePlaying;
      final map=_copyMap(curState.map);
      final grid=map[event.i][event.j];

      // //emit game over state
      // if(curState.isOver) {
      //   print("game over :${curState.isWin?" you win!":" you lose!"}");
      //   emit(GameOver(
      //       gridSize: gridSize,
      //       map: map,
      //       boomsPos: mineSweeper.boomsPos,
      //       isWin: curState.isWin
      //   ));
      //   return;
      // }

      //some situation
      if(!grid.isClose){
        print("grid have been opened.");
        return;
      }
      else{
        print({grid.isFlag?"remove flag.":"flag grid."});
      }

      //flag grid
      bool isWin=false;
      bool isOver=false;
      if(grid.gridType==GridType.booms){
        print("flag correct.");
      }

      bool isFlag=map[event.i][event.j].isFlag;
      map[event.i][event.j]=grid.copyWith(
          isFlag: !isFlag
      );
      if(_winGame(map)){
        isWin=true;
        isOver=true;
        emit(GameOver(
            gridSize: gridSize,
            map: curState.map,
            boomsPos: mineSweeper.boomsPos,
            isWin: true
        ));
      }
      emit(curState.copyWith(
          map: map,
          isWin: isWin,
          isOver: isOver,
          leftMines: booms-_countFlag(map)
      ));
    }

    //state is over:
    if(state is GameOver){
      return;
    }
  }

  void _resetGame(ResetGame event, Emitter<MineSweeperState> emit){
    print("reset game...${state.toString()}");
    mineSweeper.resetMap();
    final map=_copyMap(mineSweeper.map);
    emit(GamePlaying(map: map, leftMines: booms,isWin: false,isOver: false));
  }

  void _startGame(StartGame event,Emitter<MineSweeperState> emit){
    print("start game...");
    //print(state is GamePlaying);
    if(state is GameInit){
      mineSweeper.initMap();
      emit(GamePlaying(map: mineSweeper.map, leftMines: booms));
      //print("emit start game.");
    }
  }

  void _openAround(List<List<Grid>> map,Grid grid){
    int i=grid.i;
    int j=grid.j;

    void safeOpen(int x,int y){
      if(x<0||x>=gridSize||y<0||y>=gridSize) return;

      final tempGrid=map[x][y];

      if(!tempGrid.isClose||tempGrid.gridType==GridType.booms) return;

      map[x][y]=tempGrid.copyWith(
          isClose: false
      );

      if(tempGrid.aroundNum==0) _openAround(map,tempGrid);
    }

    safeOpen(i-1, j-1);
    safeOpen(i-1, j);
    safeOpen(i, j-1);
    safeOpen(i+1, j+1);
    safeOpen(i+1, j);
    safeOpen(i, j+1);
    safeOpen(i-1, j+1);
    safeOpen(i+1, j-1);
  }

  bool _winGame(List<List<Grid>> map){
    int openedBooms=0;

    for(int i=0;i<gridSize;i++){
      for(int j=0;j<gridSize;j++){
        if(map[i][j].isFlag==true&&map[i][j].gridType==GridType.booms) {
          openedBooms++;
        }
      }
    }

    print(_countFlag(map));
    return openedBooms==booms&&_countFlag(map)==booms;
  }
  
  int _countFlag(List<List<Grid>> map){
    int flags=0;

    for(int i=0;i<gridSize;i++){
      for(int j=0;j<gridSize;j++){
        if(map[i][j].isFlag==true) {
          flags++;
        }
      }
    }

    return flags;
  }

  List<List<Grid>> _copyMap(List<List<Grid>> map){
    return map.map((row){
      return row.map((grid){
        return grid.copyWith();
      }).toList();
    }).toList();
  }
}