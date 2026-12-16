import '../domain/diary/diary_entry.dart';

/// 기록을 메모리에만 들고 있는 저장소. 앱을 끄면 사라져요.
/// 다음 단계에서 폰 저장소(로컬 DB)로 바꿉니다.
class MemoryDiaryRepository implements DiaryRepository {
  final Map<String, DiaryEntry> _byDay = {};

  String _key(DateTime d) => '${d.year}-${d.month}-${d.day}';

  @override
  List<DiaryEntry> all() =>
      _byDay.values.toList()..sort((a, b) => a.date.compareTo(b.date));

  @override
  DiaryEntry? ofDay(DateTime day) => _byDay[_key(day)];

  @override
  void save(DiaryEntry entry) => _byDay[_key(entry.date)] = entry;
}
