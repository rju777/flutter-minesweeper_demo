import 'package:network_request/mine_sweeper/summary.dart';

class MineSweeperApp extends StatelessWidget{
  final int gridSize;
  final bool isInit=false;

  const MineSweeperApp({
    super.key,
    required this.gridSize
  });

  @override
  Widget build(BuildContext context) {
    final manager=context.watch<MineSweeperManager>();

    WidgetsBinding.instance.addPostFrameCallback((_){
      if(manager.isOver&&!manager.isHadShowDialog){
        manager.isHadShowDialog=true;
        final isWin=manager.winGame();
        DialogUtil.showGameOverDialog(
            context,
            isWin,
        );
      }
    });

    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 100,),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 200,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        width: 1,
                        color: Colors.blueAccent
                    )
                ),
                child: Center(
                  child: Text(
                    "💣left: ${manager.leftBooms}",
                    style: TextStyle(
                        fontSize: 30
                    ),
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: 125,),
          Container(
            padding: const EdgeInsets.only(left: 10,right: 10),
            child: Center(
              child: GridView.count(
                padding: const EdgeInsets.all(3),
                crossAxisSpacing: 3,
                mainAxisSpacing: 3,
                crossAxisCount: gridSize,
                childAspectRatio: 1.0,
                shrinkWrap: true,
                children: [
                  for(int i=0;i<gridSize;i++)
                    for(int j=0;j<gridSize;j++)
                      GridUI(grid: context.read<MineSweeperManager>().mineSweeper.map[i][j],),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40,),
          ElevatedButton(
              onPressed: (){
                manager.resetGame();
                print("reset...");
              },
              child: const Text(
                  "reset game"
              )
          )
        ],
      ),
    );
  }
}