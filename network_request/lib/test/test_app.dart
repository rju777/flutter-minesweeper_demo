import 'package:network_request/summary.dart';

class TestProvider extends StatefulWidget{
  TestProvider({
    super.key,
  });

  @override
  State<StatefulWidget> createState() =>TestProviderState();
}

class TestProviderState extends State<TestProvider>{
  Color _curColor=Colors.white;
  String _themeName="白色主题";

  void _changeColors (Color input){
    if (_curColor!=input){
      setState(() {
        _curColor=input;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Test(
        primaryColor: _curColor,
        themeName: _themeName,
        onUpdate: _changeColors,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: _curColor,
            title: Text(_themeName),
          ),
          body: const DeepChild(),
        )
    );
  }
}

class TestApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // 获取共享的主题数据
    final test = Test.of(context);
    if (test == null) return const SizedBox();

    return Scaffold(
      appBar: AppBar(
        // 使用共享的主色调
        backgroundColor: test.primaryColor,
        title: Text("主题：${test.themeName}"),
      ),
      body: const DeepChild(), // 深层子组件也能获取数据
    );
  }
}

