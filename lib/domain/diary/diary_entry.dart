/// 기분 종류.
enum Mood {
  happy('좋아요'),
  calm('평온해요'),
  sad('슬퍼요'),
  angry('화나요'),
  tired('피곤해요');

  const Mood(this.label);
  final String label;
}

/// 하루 기록 한 개. 나중에 서버로 옮길 수 있게 고유 번호(id)와 날짜를 붙여요.
class DiaryEntry {
  const DiaryEntry({
    required this.id,
    required this.date,
    required this.city,
    required this.mood,
    required this.memo,
    this.photoPath,
  });

  final String id;

  /// 기록한 날 (시간은 0시로 맞춤).
  final DateTime date;
  final String city;
  final Mood mood;
  final String memo;

  /// 사진은 하루 1장. 지금은 사진 고르기가 아직 없어서 비어 있어요.
  final String? photoPath;
}

/// 기록을 저장하는 곳의 약속. 지금은 메모리에만, 나중에 폰 저장소·서버로 바꿉니다.
abstract interface class DiaryRepository {
  List<DiaryEntry> all();
  DiaryEntry? ofDay(DateTime day);
  void save(DiaryEntry entry);
}
