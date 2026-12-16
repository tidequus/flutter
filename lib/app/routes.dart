/// 앱의 모든 화면 주소를 한곳에 모아 둔 파일입니다. (기획서 화면 구성 1~9번 + 채팅)
class AppRoutes {
  AppRoutes._();

  static const start = '/'; //        1. 시작 화면
  static const room = '/room'; //     2. 내 방
  static const weather = '/weather'; // 3. 오늘 날씨 받기
  static const record = '/record'; //  4. 기록하기
  static const calendar = '/calendar'; // 5. 달력 보기
  static const drawer = '/drawer'; //  6. 구름서랍
  static const mailbox = '/mailbox'; // 7. 우편함
  static const travel = '/travel'; //  8. 여행 창문
  static const settings = '/settings'; // 9. 설정
  static const chat = '/chat'; //      나중에 친구 기능을 넣을 자리
}
