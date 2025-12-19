import 'summary.dart';

// final _router=GoRouter(
//     routes: [
//       GoRoute(
//           path: '/',
//           builder: (context,state)=>TestProvider()
//       )
//     ]
// );

void main() => runApp(
    //const MyApp()
  MaterialApp(
    home: MyProvideApp()//TestProvider(),
  )

  // Test(
  //     primaryColor: Colors.blue,
  //     themeName: "蓝色主题",
  //     child: MaterialApp(
  //       home: TestApp(),
  //     )
  // )
);

class MyProvideApp extends StatelessWidget {
  const MyProvideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ChangeNotifierProvider(
        create: (context)=>MineSweeperManager(booms: 15, gridSize: 9),
        child: const MineSweeperApp(gridSize: 9),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MineSweeperPage(gridSize: 9, booms: 15),
    );
  }
}

