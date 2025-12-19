import 'package:network_request/mine_sweeper/summary.dart';

class MineSweeperManager extends ChangeNotifier{
  final int booms;
  final int gridSize;
  bool isOver=false;
  bool isInit=false;
  bool isHadShowDialog=false;
  late int leftBooms;
  late MineSweeper mineSweeper;

  MineSweeperManager({
    required this.booms,
    required this.gridSize,
  }){
    if(!isInit) initGame();
  }

  void initGame(){
    mineSweeper=MineSweeper(booms: booms, gridSize: gridSize);
    mineSweeper.initMap();
    leftBooms=booms;
    notifyListeners();
  }

  void clickGrid(Grid grid){
    if(grid.gridType==GridType.booms){
      leftBooms--;
      isOver=true;
      openAllBooms();
    }else if(grid.aroundNum==0){
      openAround(grid);
    }

    grid.isClose = false;

    if(winGame()) {
      print('you win!');
      isOver=true;
    }
    notifyListeners();
  }

  void longPressGrid(Grid grid){
    if(grid.isClose==false) return;
    grid.isFlag=!grid.isFlag;
    if(grid.isFlag) {
      leftBooms--;
    } else {
      leftBooms++;
    }

    if(grid.isFlag==true&&grid.gridType==GridType.booms){
      print("flag correct!");
    }

    if(winGame()) {
      print('you win!');
      isOver=true;
    }
    notifyListeners();
  }

  void resetGame(){
    isHadShowDialog=false;
    isOver=false;
    mineSweeper.resetMap();
    leftBooms=booms;
    notifyListeners();
  }

  bool winGame(){
    int openedBooms=0;

    for(int i=0;i<gridSize;i++){
      for(int j=0;j<gridSize;j++){
        if(mineSweeper.map[i][j].isFlag==true&&mineSweeper.map[i][j].gridType==GridType.booms) {
          openedBooms++;
        }
      }
    }

    return openedBooms==booms;
  }

  void openAround(Grid grid){
    int i=grid.i;
    int j=grid.j;

    void safeOpen(int x,int y){
      if(x<0||x>=gridSize||y<0||y>=gridSize) return;

      final tempGrid=mineSweeper.map[x][y];

      if(!tempGrid.isClose||tempGrid.gridType==GridType.booms) return;

      tempGrid.isClose=false;

      if(tempGrid.aroundNum==0) openAround(tempGrid);
    }

    safeOpen(i-1, j-1);
    safeOpen(i-1, j);
    safeOpen(i, j-1);
    safeOpen(i+1, j+1);
    safeOpen(i+1, j);
    safeOpen(i, j+1);
    safeOpen(i-1, j+1);
    safeOpen(i+1, j-1);

    notifyListeners();
  }

  void openAllBooms(){
    for(int i=0;i<mineSweeper.boomsPos.length;i++){
      int row=mineSweeper.boomsPos[i] ~/gridSize;
      int col=mineSweeper.boomsPos[i]% gridSize;
      mineSweeper.map[row][col].isClose=false;
    }
  }
}