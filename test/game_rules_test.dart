import 'package:flutter_test/flutter_test.dart';

import 'package:hello_world/application/game_controller.dart';
import 'package:hello_world/domain/diary/diary_entry.dart';
import 'package:hello_world/domain/inventory/inventory.dart';
import 'package:hello_world/domain/profile/profile.dart';
import 'package:hello_world/domain/weather/weather.dart';
import 'package:hello_world/infrastructure/memory_diary_repository.dart';

class _FixedWeather implements WeatherRepository {
  _FixedWeather(this.type);
  WeatherType type;
  @override
  Future<WeatherType> weatherOf(String city, DateTime day) async => type;
}

void main() {
  late DateTime now;
  late _FixedWeather weather;
  late GameController game;

  setUp(() {
    now = DateTime(2027, 1, 1, 9);
    weather = _FixedWeather(WeatherType.rainy);
    game = GameController(
      weather: weather,
      diary: MemoryDiaryRepository(),
      clock: () => now,
    )..startGame(Gender.female, '서울');
  });

  test('창문 아이템은 하루 1번, 자정이 지나면 다시 받는다', () async {
    await game.loadTodayWeather();
    expect(game.receiveTodayItem(), isTrue);
    expect(game.receiveTodayItem(), isFalse);
    expect(game.inventory.countOf(WeatherItem.raindrop), 1);

    // 같은 날 날씨가 바뀌어도 첫 창문 기준 그대로
    weather.type = WeatherType.sunny;
    expect(await game.loadTodayWeather(), WeatherType.rainy);

    now = DateTime(2027, 1, 2, 0, 1);
    expect(await game.loadTodayWeather(), WeatherType.sunny);
    expect(game.receiveTodayItem(), isTrue);
    expect(game.inventory.countOf(WeatherItem.sun), 1);
  });

  test('기록하면 화분이 자라고 아이템을 받고, 7번째 기록에 희귀 구름이 온다', () async {
    for (var i = 0; i < 7; i++) {
      now = DateTime(2027, 1, 1 + i * 2, 9); // 연속이 아니어도 된다
      game.saveEntry(mood: Mood.happy, memo: 'day $i');
    }
    expect(game.entries, hasLength(7));
    expect(game.plantGrowth, 7);
    expect(game.inventory.countOf(WeatherItem.rareCloud), 1);
    expect(game.mails.first.title, '희귀 구름이 왔어요');
    expect(game.entries.map((e) => e.id).toSet(), hasLength(7));
  });

  test('같은 날 다시 저장하면 보상 없이 고쳐 쓴다', () {
    game.saveEntry(mood: Mood.sad, memo: '처음');
    final id = game.todayEntry!.id;
    game.saveEntry(mood: Mood.happy, memo: '고침');
    expect(game.todayEntry!.id, id);
    expect(game.todayEntry!.memo, '고침');
    expect(game.plantGrowth, 1);
  });

  test('같은 아이템 3개를 원하는 1개로 바꾼다', () {
    final inv = Inventory()..add(WeatherItem.raindrop, 3);
    expect(inv.canTrade(WeatherItem.raindrop), isTrue);
    inv.trade(WeatherItem.raindrop, WeatherItem.sun);
    expect(inv.countOf(WeatherItem.raindrop), 0);
    expect(inv.countOf(WeatherItem.sun), 1);
    expect(
      () => inv.trade(WeatherItem.raindrop, WeatherItem.sun),
      throwsStateError,
    );
  });

  test('도시는 일주일에 한 번만 바꿀 수 있다', () {
    expect(game.changeCity('부산'), isTrue);
    now = now.add(const Duration(days: 3));
    expect(game.changeCity('제주'), isFalse);
    now = now.add(const Duration(days: 4));
    expect(game.changeCity('제주'), isTrue);
  });

  test('여행 창문 아이템은 하루 1번', () async {
    await game.peekTravel('부산');
    expect(game.receiveTravelItem(), isTrue);
    expect(game.receiveTravelItem(), isFalse);
  });
}
