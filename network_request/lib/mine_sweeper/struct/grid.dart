import 'package:equatable/equatable.dart';

enum GridType{
  booms,
  number
}

class Grid extends Equatable{
  GridType gridType;
  int aroundNum;
  bool isClose;
  bool isFlag;
  final int i;
  final int j;

  Grid({
    this.gridType=GridType.number,
    this.aroundNum=0,
    this.isClose=true,
    this.isFlag=false,
    required this.i,
    required this.j
  });

  Grid copyWith({
    int ? i,
    int ? j,
    int ? aroundNum,
    GridType ? gridType,
    bool ? isFlag,
    bool ? isClose
}){
    return Grid(
      i: i??this.i,
      j: j?? this.j,
      aroundNum: aroundNum??this.aroundNum,
      gridType: gridType?? this.gridType,
      isClose: isClose??this.isClose,
      isFlag: isFlag??this.isFlag
    );
}

@override
  // TODO: implement props
  List<Object?> get props => [i,j,aroundNum,gridType,isClose,isFlag];
}