import 'package:network_request/mine_sweeper/summary.dart';

class DialogUtil{
  static void showGameOverDialog(BuildContext context,bool isWin){
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context){
          return AlertDialog(
            title: Text(
              isWin?" You Winner! ":" Game Over! ",
            ),
            content: Text(
              isWin?" You find all booms! ":" Reset game? "
            ),
            actions: [
              TextButton(
                  onPressed: ()=>Navigator.pop(context),
                  child: const Text("cancel")
              ),
              // ElevatedButton(
              //     onPressed: (){
              //       Navigator.pop(context);
              //       onRestart;
              //     },
              //     child: const Text("new game")
              // )
            ],
          );
        }
    );
  }
}