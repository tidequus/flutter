import 'package:material_ui/material_ui.dart';

import '../application/game_controller.dart';
import '../infrastructure/fake_weather_repository.dart';
import '../infrastructure/memory_diary_repository.dart';
import '../presentation/screens/calendar_screen.dart';
import '../presentation/screens/chat_screen.dart';
import '../presentation/screens/drawer_screen.dart';
import '../presentation/screens/mailbox_screen.dart';
import '../presentation/screens/record_screen.dart';
import '../presentation/screens/room_screen.dart';
import '../presentation/screens/settings_screen.dart';
import '../presentation/screens/start_screen.dart';
import '../presentation/screens/travel_screen.dart';
import '../presentation/screens/weather_screen.dart';
import 'app_scope.dart';
import 'routes.dart';
import 'theme.dart';

class CloudDrawerApp extends StatefulWidget {
  const CloudDrawerApp({super.key, this.controller});

  /// 테스트에서 가짜 시계 등을 넣을 때 씁니다. 비워두면 기본값으로 만들어요.
  final GameController? controller;

  @override
  State<CloudDrawerApp> createState() => _CloudDrawerAppState();
}

class _CloudDrawerAppState extends State<CloudDrawerApp> {
  late final GameController _controller =
      widget.controller ??
      GameController(
        weather: const FakeWeatherRepository(),
        diary: MemoryDiaryRepository(),
      );

  @override
  Widget build(BuildContext context) {
    return AppScope(
      controller: _controller,
      child: MaterialApp(
        title: '구름서랍',
        debugShowCheckedModeBanner: false,
        theme: buildPaperTheme(),
        initialRoute: AppRoutes.start,
        routes: {
          AppRoutes.start: (_) => const StartScreen(),
          AppRoutes.room: (_) => const RoomScreen(),
          AppRoutes.weather: (_) => const WeatherScreen(),
          AppRoutes.record: (_) => const RecordScreen(),
          AppRoutes.calendar: (_) => const CalendarScreen(),
          AppRoutes.drawer: (_) => const DrawerScreen(),
          AppRoutes.mailbox: (_) => const MailboxScreen(),
          AppRoutes.travel: (_) => const TravelScreen(),
          AppRoutes.settings: (_) => const SettingsScreen(),
          AppRoutes.chat: (_) => const ChatScreen(),
        },
      ),
    );
  }
}
