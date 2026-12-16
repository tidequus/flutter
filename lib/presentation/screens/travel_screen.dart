import 'package:material_ui/material_ui.dart';

import '../../app/app_scope.dart';
import '../../domain/profile/profile.dart';
import '../widgets/sticker.dart';

/// 8. 여행 창문: 하루 한 번 다른 도시 날씨를 구경하고 그 도시 아이템을 1개 받아요.
class TravelScreen extends StatelessWidget {
  const TravelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final game = AppScope.of(context);
    final others = kCities.where((c) => c != game.profile!.city);
    final weather = game.travelWeather;

    return Scaffold(
      appBar: AppBar(title: const Text('여행 창문')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('어느 도시를 구경할까요?'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final city in others)
                ChoiceChip(
                  label: Text(city),
                  selected: game.travelCity == city,
                  onSelected: game.travelledToday
                      ? null
                      : (_) => game.peekTravel(city),
                ),
            ],
          ),
          const SizedBox(height: 24),
          if (weather != null) ...[
            Text(
              '${game.travelCity} 날씨: ${weather.label}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 150,
              child: StickerCard(
                label: weather.item.label,
                icon: itemIcon(weather.item),
                color: itemColor(weather.item),
                tilt: 0.03,
              ),
            ),
            const SizedBox(height: 16),
          ],
          if (game.travelledToday)
            const Text('오늘 여행은 끝났어요. 내일 또 떠나요.', textAlign: TextAlign.center)
          else
            FilledButton(
              onPressed: weather == null ? null : game.receiveTravelItem,
              child: const Text('이 도시 아이템 받기'),
            ),
        ],
      ),
    );
  }
}
