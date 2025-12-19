import '../summary.dart';

class Test extends InheritedWidget{
  Color primaryColor;
  final String themeName;
  final void Function(Color) onUpdate;

  Test({
    super.key,
    this.primaryColor=Colors.white,
    required this.themeName,
    required this.onUpdate,
    required super.child
});

  static Test? of(BuildContext context){
    return context.dependOnInheritedWidgetOfExactType<Test>();
  }

  @override
  bool updateShouldNotify(covariant Test oldWidget) {
    print("if should notify?:${primaryColor !=oldWidget.primaryColor ||
        themeName != oldWidget.themeName}");
    return primaryColor !=oldWidget.primaryColor ||
    themeName != oldWidget.themeName;
  }
}
