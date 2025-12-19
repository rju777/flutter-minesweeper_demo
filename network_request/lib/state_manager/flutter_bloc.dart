import 'package:network_request/mine_sweeper/summary.dart';

class CounterCubit extends Cubit<int>{
  CounterCubit():super(0);

  void onIncrementPressed()=>emit(state+1);

  void onDecrementPressed()=>emit (state-1);
}

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BLoC 计数器')),
      body: BlocBuilder<CounterCubit, int>(
        // 监听 CounterBloc 的状态变化，状态更新时重建
        builder: (context, count) {
          return Center(
            child: Text(
              '当前计数: $count', // 展示状态中的 count
              style: const TextStyle(fontSize: 24),
            ),
          );
        },
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            // 发送“增加”事件
            onPressed: () => context.read<CounterCubit>().onIncrementPressed(),
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            // 发送“减少”事件
            onPressed: () => context.read<CounterCubit>().onDecrementPressed(),
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}