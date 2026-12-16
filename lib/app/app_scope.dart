import 'package:material_ui/material_ui.dart';

import '../application/game_controller.dart';

/// 모든 화면이 같은 GameController를 쓰도록 위에서 내려주는 상자입니다.
/// 컨트롤러가 바뀌면 이 상자를 쓰는 화면이 다시 그려져요.
class AppScope extends InheritedNotifier<GameController> {
  const AppScope({
    super.key,
    required GameController controller,
    required super.child,
  }) : super(notifier: controller);

  static GameController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
