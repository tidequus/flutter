/// 날씨 종류와, 날씨마다 받는 아이템입니다. (기획서의 "날씨 아이템" 표)
enum WeatherItem {
  sun('해'),
  cloud('구름'),
  raindrop('빗방울'),
  snowflake('눈송이'),
  rareCloud('희귀 구름');

  const WeatherItem(this.label);
  final String label;

  /// 바꾸기(3개 → 1개)로 고를 수 있는 아이템. 희귀 구름은 보상으로만 받아요.
  static const tradable = [sun, cloud, raindrop, snowflake];
}

enum WeatherType {
  sunny('맑음', WeatherItem.sun),
  cloudy('흐림', WeatherItem.cloud),
  rainy('비', WeatherItem.raindrop),
  snowy('눈', WeatherItem.snowflake);

  const WeatherType(this.label, this.item);
  final String label;
  final WeatherItem item;
}

/// 날씨를 가져오는 곳의 약속(인터페이스). 지금은 가짜 날씨를 쓰고,
/// 나중에 백엔드(기상청 API 중계)로 바꿔 끼웁니다.
abstract interface class WeatherRepository {
  Future<WeatherType> weatherOf(String city, DateTime day);
}
