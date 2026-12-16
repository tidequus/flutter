/// 시작할 때 고르는 캐릭터 성별.
enum Gender {
  male('남자'),
  female('여자');

  const Gender(this.label);
  final String label;
}

/// 고를 수 있는 도시 목록. 나중에 실제 위치·더 많은 도시로 바꿉니다.
const kCities = ['서울', '부산', '인천', '대구', '대전', '광주', '울산', '제주'];

/// 사용자 정보: 캐릭터, 도시, 알림 시간.
class Profile {
  const Profile({
    required this.gender,
    required this.city,
    required this.cityChangedAt,
    this.notifyHour = 8,
    this.notifyMinute = 0,
  });

  final Gender gender;
  final String city;

  /// 도시는 일주일에 한 번만 바꿀 수 있어서, 마지막으로 바꾼 날을 기억해요.
  final DateTime cityChangedAt;
  final int notifyHour;
  final int notifyMinute;

  bool canChangeCity(DateTime now) =>
      now.difference(cityChangedAt) >= const Duration(days: 7);

  Profile copyWith({
    String? city,
    DateTime? cityChangedAt,
    int? notifyHour,
    int? notifyMinute,
  }) => Profile(
    gender: gender,
    city: city ?? this.city,
    cityChangedAt: cityChangedAt ?? this.cityChangedAt,
    notifyHour: notifyHour ?? this.notifyHour,
    notifyMinute: notifyMinute ?? this.notifyMinute,
  );
}
