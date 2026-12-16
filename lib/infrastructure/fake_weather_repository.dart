import '../domain/weather/weather.dart';

/// 가짜 날씨. 도시와 날짜로 날씨를 정해서, 같은 날 같은 도시는 늘 같은 날씨예요.
/// 나중에 백엔드(기상청 단기예보 중계)를 부르는 진짜 저장소로 바꿉니다.
class FakeWeatherRepository implements WeatherRepository {
  const FakeWeatherRepository();

  @override
  Future<WeatherType> weatherOf(String city, DateTime day) async {
    final seed =
        city.codeUnits.fold(0, (sum, c) => sum + c) +
        day.year * 372 +
        day.month * 31 +
        day.day;
    return WeatherType.values[seed % WeatherType.values.length];
  }
}
