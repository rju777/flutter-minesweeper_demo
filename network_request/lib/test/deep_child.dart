import 'package:network_request/summary.dart';

class DeepChild extends StatelessWidget{
  const DeepChild({super.key});

  @override
  Widget build(BuildContext context) {
    final test=Test.of(context);
    if(test==null) return const Text("没有找到Test实例");
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 70,),
          Container(
            height: 80,
            width: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(7),
              border: Border.all(width: 1,color: Colors.black),
              color: test.primaryColor
            ),
          ),
          const SizedBox(height: 40,),
          GestureDetector(
            onTap: (){
              Color newColor=changeColors(test.primaryColor);
              test.onUpdate(newColor);
              print("change colors:${test.primaryColor}");
            },
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(width: 1,color: Colors.black),
                borderRadius: BorderRadius.circular(7)
              ),
              child: Text("点击切换主题色"),
            ),
          )
        ],
      ),
    );
  }
}

Color changeColors (Color input){
  if(input==Colors.white) return Colors.black;
  else if(input==Colors.black) return Colors.red;
  else if(input==Colors.red) return Colors.orange;
  else if(input==Colors.orange) return Colors.yellow;
  else if(input==Colors.yellow) return Colors.green;
  else if(input==Colors.green) return Colors.cyan;
  else if(input==Colors.cyan) return Colors.blue;
  else if(input==Colors.blue) return Colors.purple;
  else if(input==Colors.purple) return Colors.pink;
  else return Colors.white;
}
