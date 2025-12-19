import 'package:network_request/mine_sweeper/summary.dart';

class MineSweeperPage extends StatelessWidget{
  final int gridSize;
  final int booms;

  const MineSweeperPage({
    required this.gridSize,
    required this.booms
});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context)=>MineSweeperBloc(gridSize: gridSize,booms: booms),
      child: Scaffold(
        appBar: AppBar(title:const Text("mine sweeper"),),
        body: BlocListener<MineSweeperBloc,MineSweeperState>(
          listener: (context,state){
            if(state is GameOver){
              DialogUtil.showGameOverDialog(
                  context,
                  state.isWin,
              );
            }
          },
          child: Column(
            children: [
              const SizedBox(height: 75,),
              //count booms
              BlocBuilder<MineSweeperBloc,MineSweeperState>(
                  builder: (context,state){
                    if(state is GamePlaying){
                      return Row(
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
                                "💣left: ${state.leftMines}",
                                style: const TextStyle(
                                    fontSize: 30
                                ),
                              ),
                            ),
                          )
                        ],
                      );
                    }
                    return const SizedBox();
                  }
              ),
              const SizedBox(height: 50,),
              //booms grids
              BlocBuilder<MineSweeperBloc,MineSweeperState>(
                  builder: (context,state){
                    if(state is GamePlaying){
                      return Container(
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
                                  BlocGridUI(
                                    grid: state.map[i][j],
                                    click: (){
                                      context.read<MineSweeperBloc>().add(ClickGrid(i: i, j: j));
                                    },
                                    longPress:(){
                                      context.read<MineSweeperBloc>().add(LongPressGrid(i: i, j: j));
                                    },
                                  ),
                            ],
                          ),
                        ),
                      );
                    }
                    else if(state is GameInit){
                      return Center(
                        child: GestureDetector(
                          onTap: (){
                            context.read<MineSweeperBloc>().add(StartGame());
                          },
                          child:Container(
                            padding: const EdgeInsets.all(5),
                            child: const Text("start game"),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(7),
                                border: Border.all(width: 1,color: Colors.blueAccent)
                            ),
                          ),
                        ),
                      );
                    }

                    print("game over!${state.toString()}");
                    final overState=state as GameOver;
                    return Container(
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
                                BlocGridUI(
                                  grid: overState.map[i][j],
                                  click: (){
                                    //context.read<MineSweeperBloc>().add(ClickGrid(i: i, j: j));
                                  },
                                  longPress:(){
                                    //context.read<MineSweeperBloc>().add(LongPressGrid(i: i, j: j));
                                  },
                                ),
                          ],
                        ),
                      ),
                    );
                  }
              ),
              const SizedBox(height: 50,),
              //reset bottom
              BlocBuilder<MineSweeperBloc,MineSweeperState>(
                  builder: (context,state){
                    return ElevatedButton(
                        onPressed: (){
                          context.read<MineSweeperBloc>().add(ResetGame());
                          print("reset...");
                        },
                        child: const Text(
                            "reset game"
                        )
                    );
                  }
              )
            ],
          ),
        )
      ),
    );
  }
}