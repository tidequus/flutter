import '../weather/weather.dart';

/// 구름서랍 속 아이템 개수.
class Inventory {
  final Map<WeatherItem, int> _counts = {};

  int countOf(WeatherItem item) => _counts[item] ?? 0;

  int get total => _counts.values.fold(0, (sum, n) => sum + n);

  void add(WeatherItem item, [int amount = 1]) {
    _counts[item] = countOf(item) + amount;
  }

  /// 같은 아이템 3개를 원하는 아이템 1개로 바꿀 수 있는지.
  bool canTrade(WeatherItem from) => countOf(from) >= 3;

  /// 같은 아이템 3개 → 원하는 아이템 1개.
  void trade(WeatherItem from, WeatherItem to) {
    if (!canTrade(from)) {
      throw StateError('${from.label}이(가) 3개 이상 있어야 바꿀 수 있어요.');
    }
    if (from == to) {
      throw ArgumentError('같은 아이템으로는 바꿀 수 없어요.');
    }
    _counts[from] = countOf(from) - 3;
    add(to);
  }
}
