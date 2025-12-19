import 'package:network_request/mine_sweeper/summary.dart';

class MineSweeper{
  final int booms;
  final int gridSize;
  List<List<Grid>> map=[];
  List<int> boomsPos=[];

  MineSweeper({
    required this.booms,
    required this.gridSize
  }){
    initMap();
  }

  void initMap(){
    //create null map:
    map = List.generate(gridSize, (row) {
      return List.generate(gridSize, (col) {
        return Grid(i: row,j: col); // 初始化为非地雷，周围地雷数0
      });
    });

    createBooms();
  }

  void resetMap(){
    //reset map:
    for(int i=0;i<gridSize;i++){
      for(int j=0;j<gridSize;j++){
        map[i][j].gridType=GridType.number;
        map[i][j].isClose=true;
        map[i][j].isFlag=false;
        map[i][j].aroundNum=0;
      }
    }

    createBooms();
  }

  void createBooms(){
    //create booms:
    // 1. 生成所有格子的“唯一索引”（0 ~ row*col-1），代表每个格子的位置
    boomsPos = List.generate(gridSize * gridSize, (index) => index);

    // 2. 随机打乱索引列表，取前mineTotal个作为地雷位置（确保不重复）
    boomsPos.shuffle(); // 随机打乱
    List<int> mineIndexes = boomsPos.take(booms).toList(); // 取前10个

    // 3. 给选中的位置标记地雷
    for (int mineIndex in mineIndexes) {
      int row = mineIndex ~/ gridSize; // 索引转行号（整除列数）
      int col = mineIndex % gridSize;  // 索引转列号（取余列数）
      map[row][col].gridType = GridType.booms;
      map[row][col].aroundNum = -1; // 地雷格子的数量标记为-1（区分非地雷）

      //4.地雷周围八个格子，检测到的地雷数量均+1
      if(row-1>=0) map[row-1][col].aroundNum ++;
      if(col-1>=0) map[row][col-1].aroundNum ++;
      if(row-1>=0&&col-1>=0) map[row-1][col-1].aroundNum ++;
      if(row+1<gridSize) map[row+1][col].aroundNum ++;
      if(col+1<gridSize) map[row][col+1].aroundNum ++;
      if(row+1<gridSize&&col-1>=0) map[row+1][col-1].aroundNum ++;
      if(row-1>=0&&col+1<gridSize) map[row-1][col+1].aroundNum ++;
      if(row+1<gridSize&&col+1<gridSize) map[row+1][col+1].aroundNum ++;
    }
  }
}