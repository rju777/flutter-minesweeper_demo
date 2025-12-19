import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChangeModel extends ChangeNotifier {
  int count = 0;
  int get Count => count;

  void Click() {
    count++;
    notifyListeners();
  }

  void Clear() {
    count = 0;
    notifyListeners();
  }
}

class StateApp extends StatelessWidget {
  const StateApp({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<ChangeModel>();

    return Center(
      child: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.15,
          ),
          ElevatedButton(
              onPressed: () {
                context.read<ChangeModel>().Click();
                print('${context.read<ChangeModel>().count}');
              },
              child: Text('click me ${context.read<ChangeModel>().count}')),
          const SizedBox(
            height: 20,
          ),
          ElevatedButton(
              onPressed: () {
                context.read<ChangeModel>().Clear();
                print('${context.read<ChangeModel>().count}');
              },
              child: const Text('click me clear')),
          const SizedBox(
            height: 20,
          ),
          Container(
            child: Text(' now times: ${context.read<ChangeModel>().count}'),
          )
        ],
      ),
    );
  }
}
