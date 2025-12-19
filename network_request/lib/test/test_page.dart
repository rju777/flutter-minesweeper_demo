import 'package:network_request/summary.dart';

class TestPage extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    final test=Test.of(context);
    if(test==null) {
      return const SizedBox();
    } else{
      return Scaffold(
        appBar: AppBar(
          backgroundColor: test.primaryColor,
          title: Text(
            test.themeName,
            style: TextStyle(
                color: test.primaryColor
            ),
          ),
        ),
        body: const DeepChild(),
      );
    }

  }
}

