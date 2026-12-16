import 'package:flutter/foundation.dart';

import '../domain/diary/diary_entry.dart';
import '../domain/inventory/inventory.dart';
import '../domain/mail/mail.dart';
import '../domain/profile/profile.dart';
import '../domain/weather/weather.dart';

/// 게임 규칙(보상 규칙, 지급 기준)을 한곳에서 처리하는 곳입니다.
/// 화면은 이 컨트롤러에 "창문 열기", "기록하기" 같은 일을 부탁하기만 해요.
class GameController extends ChangeNotifier {
  GameController({
    required this._weather,
    required this._diary,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final WeatherRepository _weather;
  final DiaryRepository _diary;
  final DateTime Function() _clock;

  final inventory = Inventory();
  final List<Mail> mails = [];

  Profile? profile;

  /// 화분이 자란 정도 (기록할 때마다 물 1번, 해 아이템이면 더 빨리).
  int plantGrowth = 0;

  WeatherType? todayWeather;
  DateTime? _windowOpenedOn;
  DateTime? _travelOpenedOn;
  String? travelCity;
  WeatherType? travelWeather;
  int _mailSeq = 0;

  /// 폰 시간 기준 오늘 (자정에 바뀜).
  DateTime get today {
    final now = _clock();
    return DateTime(now.year, now.month, now.day);
  }

  bool get hasProfile => profile != null;
  bool get receivedToday => _windowOpenedOn == today;
  bool get travelledToday => _travelOpenedOn == today;
  int get unreadMails => mails.where((m) => !m.read).length;
  List<DiaryEntry> get entries => _diary.all();
  DiaryEntry? get todayEntry => _diary.ofDay(today);
  DiaryEntry? entryOf(DateTime day) => _diary.ofDay(day);

  // 1. 시작 화면 -----------------------------------------------------------
  void startGame(Gender gender, String city) {
    profile = Profile(
      gender: gender,
      city: city,
      cityChangedAt: today.subtract(const Duration(days: 7)),
    );
    // 백업 알림은 원래 한 달에 한 번 와요. 지금은 시작할 때 한 번만 보내요.
    _sendMail('백업해 두면 안심이에요', '설정에서 백업 내보내기로 기록을 파일로 저장할 수 있어요.');
    _sendMail('구름서랍에 오신 걸 환영해요', '창문을 열면 오늘 날씨 아이템을 받을 수 있어요.');
    notifyListeners();
  }

  // 3. 오늘 날씨 받기 ------------------------------------------------------
  /// 그날 처음 창문을 열 때의 날씨로 정하고, 하루 동안 바뀌지 않아요.
  Future<WeatherType> loadTodayWeather() async {
    if (receivedToday && todayWeather != null) return todayWeather!;
    todayWeather = await _weather.weatherOf(profile!.city, today);
    notifyListeners();
    return todayWeather!;
  }

  /// 하루 1번 날씨 아이템 받기. 이미 받았으면 false.
  bool receiveTodayItem() {
    if (receivedToday || todayWeather == null) return false;
    _windowOpenedOn = today;
    inventory.add(todayWeather!.item);
    if (todayWeather == WeatherType.sunny) plantGrowth++;
    notifyListeners();
    return true;
  }

  // 4. 기록하기 ------------------------------------------------------------
  /// 오늘 기록 저장. 처음 기록하는 날이면 화분 물 + 아이템 1개를 더 받아요.
  void saveEntry({required Mood mood, required String memo}) {
    final isFirstToday = todayEntry == null;
    final entry = DiaryEntry(
      id: todayEntry?.id ?? 'entry-${_clock().microsecondsSinceEpoch}',
      date: today,
      city: profile!.city,
      mood: mood,
      memo: memo,
    );
    _diary.save(entry);
    if (isFirstToday) {
      plantGrowth++;
      inventory.add((todayWeather ?? WeatherType.cloudy).item);
      if (_diary.all().length == 7) {
        inventory.add(WeatherItem.rareCloud);
        _sendMail('희귀 구름이 왔어요', '기록이 7번 쌓였어요. 구름서랍에 희귀 구름을 넣어 두었어요.');
      }
    }
    notifyListeners();
  }

  // 6. 구름서랍 ------------------------------------------------------------
  void trade(WeatherItem from, WeatherItem to) {
    inventory.trade(from, to);
    notifyListeners();
  }

  // 7. 우편함 --------------------------------------------------------------
  void readMail(Mail mail) {
    mail.read = true;
    notifyListeners();
  }

  void _sendMail(String title, String body) {
    mails.insert(
      0,
      Mail(
        id: 'mail-${_mailSeq++}',
        title: title,
        body: body,
        sentAt: _clock(),
      ),
    );
  }

  // 8. 여행 창문 -----------------------------------------------------------
  Future<WeatherType> peekTravel(String city) async {
    travelCity = city;
    travelWeather = await _weather.weatherOf(city, today);
    notifyListeners();
    return travelWeather!;
  }

  /// 하루 1번 다른 도시 아이템 받기.
  bool receiveTravelItem() {
    if (travelledToday || travelWeather == null) return false;
    _travelOpenedOn = today;
    inventory.add(travelWeather!.item);
    notifyListeners();
    return true;
  }

  // 9. 설정 ----------------------------------------------------------------
  /// 도시 바꾸기 (일주일에 1번). 바꿀 수 없으면 false.
  bool changeCity(String city) {
    final p = profile!;
    if (!p.canChangeCity(_clock()) || city == p.city) return false;
    profile = p.copyWith(city: city, cityChangedAt: _clock());
    notifyListeners();
    return true;
  }

  void setNotifyTime(int hour, int minute) {
    profile = profile!.copyWith(notifyHour: hour, notifyMinute: minute);
    notifyListeners();
  }
}
