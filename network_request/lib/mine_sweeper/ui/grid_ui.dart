import  'package:network_request/mine_sweeper/summary.dart';

class GridUI extends StatefulWidget{
  final Grid grid;

  const GridUI({
    super.key,
    required this.grid
  });

  @override
  State<StatefulWidget> createState() =>GridUIState();
}

class GridUIState extends State<GridUI>{
  bool _disableTap=false;

  @override
  Widget build(BuildContext context) {
    final manager=context.watch<MineSweeperManager>();

    if(widget.grid.isClose==true){
      if(widget.grid.isFlag==true){
        return GestureDetector(
          onTap: (){
            if(_disableTap) return;
            print("click${widget.grid.i},${widget.grid.j} :${widget.grid.gridType},${widget.grid.aroundNum},${widget.grid.isFlag}");
            //manager.ClickGrid(grid);
          },
          onLongPress: (){
            setState(() {
              _disableTap=true;
            });
            print("long press${widget.grid.i},${widget.grid.j} :${widget.grid.gridType},cancel flag");
            manager.longPressGrid(widget.grid);
          },
          onLongPressEnd: (_){
            setState(() {
              _disableTap=false;
            });
          },
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(7),
            ),
            child:const Center(
              child: Text(
                "🚩",
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
            ),
          ),
        );
      }else{
        return GestureDetector(
          onTap: (){
            if(_disableTap) return;
            print("click${widget.grid.i},${widget.grid.j} :${widget.grid.gridType},${widget.grid.aroundNum},${widget.grid.isClose}");
            if(widget.grid.gridType==GridType.booms) {
              manager.isOver = true;
            }
            manager.clickGrid(widget.grid);
          },
          onLongPress: (){
            setState(() {
              _disableTap=true;
            });
            print("long press${widget.grid.i},${widget.grid.j} :${widget.grid.gridType},put flag.");
            manager.longPressGrid(widget.grid);
          },
          onLongPressEnd: (_){
            setState(() {
              _disableTap=false;
            });
          },
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(7),
            ),
          ),
        );
      }
    }
    else{
      return GestureDetector(
        onTap: (){
          print("click${widget.grid.i},${widget.grid.j} :had been opened.");
        },
        child: Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(7),
          ),
          child: Center(
            child: Text(
              widget.grid.gridType==GridType.booms?"💣":widget.grid.aroundNum==0?"":"${widget.grid.aroundNum}",
              style: const TextStyle(
                  fontSize: 20,
                  color: Colors.blueAccent
              ),
            ),
          ),
        ),
      );
    }
  }
}