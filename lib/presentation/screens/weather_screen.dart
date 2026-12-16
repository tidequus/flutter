import 'package:material_ui/material_ui.dart';

import '../../app/app_scope.dart';
import '../../domain/weather/weather.dart';
import '../widgets/sticker.dart';

/// 3. 오늘 날씨 받기: 창문을 누르면 날씨 아이템을 받는 장면이 나와요.
/// 지금은 가짜 날씨예요. 위치 권한과 실제 날씨는 다음 단계에서 붙여요.
class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  late final Future<WeatherType> _weather = AppScope.of(context)
      .loadTodayWeather();
  bool _justReceived = false;

  @override
  Widget build(BuildContext context) {
    final game = AppScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('오늘 날씨 받기')),
      body: FutureBuilder<WeatherType>(
        future: _weather,
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final weather = snap.data!;
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                '오늘 ${game.profile!.city} 날씨: ${weather.label}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 180,
                child: StickerCard(
                  label: weather.item.label,
                  subtitle: '오늘의 날씨 아이템',
                  icon: itemIcon(weather.item),
                  color: itemColor(weather.item),
                  tilt: -0.03,
                ),
              ),
              const SizedBox(height: 24),
              if (_justReceived)
                Text(
                  '${weather.item.label}을(를) 받았어요! 구름서랍에 넣었어요.',
                  textAlign: TextAlign.center,
                )
              else if (game.receivedToday)
                const Text(
                  '오늘은 이미 받았어요. 내일 또 만나요.',
                  textAlign: TextAlign.center,
                )
              else
                FilledButton(
                  onPressed: () {
                    if (game.receiveTodayItem()) {
                      setState(() => _justReceived = true);
                    }
                  },
                  child: const Text('받기'),
                ),
              const SizedBox(height: 12),
              const Text(
                '지금은 연습용 가짜 날씨예요.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12),
              ),
            ],
          );
        },
      ),
    );
  }
}
