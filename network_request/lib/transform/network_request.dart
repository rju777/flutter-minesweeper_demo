import 'package:network_request/summary.dart';

class NetworkRequest extends StatefulWidget {
  const NetworkRequest({super.key});

  @override
  State<NetworkRequest> createState() => _NetworkRequestState();
}

class _NetworkRequestState extends State<NetworkRequest> {
  String _result1 = "todos: 点击按钮请求数据";
  // String _result2 = "posts: 点击按钮请求数据";
  // String _result3 = "comments: 点击按钮请求数据";
  // String _result4 = "albums: 点击按钮请求数据";
  // String _result5 = "photos: 点击按钮请求数据";
  // String _result6 = "users: 点击按钮请求数据";

  List<String> results=[];

  void _fetch() async {
    results.clear();
    final dio = Dio();
    try {
      List<Response> responses=await Future.wait(
          [
            dio.post("https://jsonplaceholder.typicode.com/users"),
            dio.get("https://jsonplaceholder.typicode.com/albums/1")
          ],
      );
      final response1 = await dio.get(
          "https://jsonplaceholder.typicode.com/photos/5000",
      );
      // final response2 = await dio.get(
      //   "https://jsonplaceholder.typicode.com/posts/100",
      // );
      // final response3 = await dio.get(
      //   "https://jsonplaceholder.typicode.com/comments/300",
      // );
      // final response4 = await dio.get(
      //   "https://jsonplaceholder.typicode.com/albums/100",
      // );
      // final response5 = await dio.get(
      //   "https://jsonplaceholder.typicode.com/photos/2000",
      // );
      // final response6 = await dio.get(
      //   "https://jsonplaceholder.typicode.com/users/7",
      // );

      setState(() {
        for(int i=0;i<responses.length;i++){
          results.add(responses[i].data.toString());
        }
        _result1 = "请求成功：\n${response1.data.toString()}";
        // _result2="请求成功：\n${response2.data.toString()}";
        // _result3="请求成功：\n${response3.data.toString()}";
        // _result4="请求成功：\n${response4.data.toString()}";
        // _result5="请求成功：\n${response5.data.toString()}";
        // _result6="请求成功：\n${response6.data.toString()}";
      });
    } catch (e) {
      setState(() {
        _result1 = "请求失败：\n$e";
        print(_result1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: <Widget>[
                  SliverToBoxAdapter(
                    child: Text(
                      _result1
                    ),
                  ),
                  SliverList(
                      delegate: SliverChildBuilderDelegate(( context,index){
                        print(results.length);
                        return Padding(
                            padding: const EdgeInsets.all(10),
                          child: Text(
                            "$results[index]\n\n"
                          ),
                        );
                      },
                    childCount: results.length
                  ),
                  )
                ],
              ),
            ),
            ElevatedButton(
              onPressed: _fetch,
              child: const Text("请求数据"),
            ),
          ],
        ),
      ),
    );
  }
}
