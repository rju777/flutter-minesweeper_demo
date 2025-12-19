import 'package:network_request/mine_sweeper/summary.dart';

class BlocGridUI extends StatefulWidget{
  final Grid grid;
  final VoidCallback click;
  final VoidCallback longPress;

  const BlocGridUI({
    super.key,
    required this.click,
    required this.longPress,
    required this.grid
  });

  @override
  State<StatefulWidget> createState() =>BlocGridUIState();
}

class BlocGridUIState extends State<BlocGridUI>{
  bool _disableTap=false;

  @override
  void didUpdateWidget(covariant BlocGridUI oldWidget) {
    super.didUpdateWidget(oldWidget);
    if(widget.grid!=oldWidget.grid){
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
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
            widget.longPress();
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
      }
      else{
        return GestureDetector(
          onTap: (){
            if(_disableTap) return;
            print("click${widget.grid.i},${widget.grid.j} :${widget.grid.gridType},${widget.grid.aroundNum},${widget.grid.isClose}");
            widget.click();
          },
          onLongPress: (){
            setState(() {
              _disableTap=true;
            });
            print("long press${widget.grid.i},${widget.grid.j} :${widget.grid.gridType},put flag.");
            widget.longPress();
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