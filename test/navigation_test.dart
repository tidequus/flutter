import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:hello_world/app/app.dart';

/// 9개 화면을 실제로 눌러서 오가는 테스트입니다.
void main() {
  Future<void> open(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  Future<void> back(WidgetTester tester) async {
    await tester.pageBack();
    await tester.pumpAndSettle();
  }

  testWidgets('시작 화면에서 내 방으로, 그리고 9개 화면을 모두 오간다', (tester) async {
    // Galaxy S23 Ultra 정도의 세로 화면
    tester.view.physicalSize = const Size(1440, 3088);
    tester.view.devicePixelRatio = 3.5;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const CloudDrawerApp());

    // 1. 시작 화면
    expect(find.text('구름서랍'), findsOneWidget);
    await open(tester, find.text('여자'));
    await open(tester, find.text('부산'));
    await open(tester, find.text('시작하기'));

    // 2. 내 방
    expect(find.text('내 방'), findsOneWidget);
    expect(find.text('새 편지 2통'), findsOneWidget);

    // 3. 오늘 날씨 받기
    await open(tester, find.text('창문'));
    expect(find.text('오늘 날씨 받기'), findsOneWidget);
    await open(tester, find.text('받기'));
    expect(find.textContaining('구름서랍에 넣었어요'), findsOneWidget);
    await back(tester);
    expect(find.text('오늘 받음'), findsOneWidget);

    // 4. 기록하기
    await open(tester, find.text('책상 달력'));
    expect(find.text('기록하기'), findsOneWidget);
    await open(tester, find.text('좋아요'));
    await tester.enterText(find.byType(TextField), '첫 기록');
    await open(tester, find.text('저장하기'));
    expect(find.text('오늘 기록함'), findsOneWidget);
    expect(find.text('0단계'), findsNothing); // 화분이 자랐다

    // 5. 달력 보기 (오늘 기록을 눌러 본다)
    await open(tester, find.text('달력 보기'));
    final today = DateTime.now();
    await open(tester, find.text('${today.day}').last);
    expect(find.textContaining('첫 기록'), findsOneWidget);
    await open(tester, find.text('닫기'));
    await back(tester);

    // 6. 구름서랍 (창문 1개 + 기록 1개 = 2개)
    await open(tester, find.text('구름서랍'));
    expect(find.text('모은 아이템 2개'), findsOneWidget);
    await back(tester);

    // 7. 우편함
    await open(tester, find.text('우편함'));
    await open(tester, find.text('구름서랍에 오신 걸 환영해요'));
    await open(tester, find.text('닫기'));
    await back(tester);
    expect(find.text('새 편지 1통'), findsOneWidget);

    // 8. 여행 창문
    await open(tester, find.text('여행 창문'));
    await open(tester, find.text('서울'));
    await open(tester, find.text('이 도시 아이템 받기'));
    expect(find.text('오늘 여행은 끝났어요. 내일 또 떠나요.'), findsOneWidget);
    await back(tester);
    expect(find.text('오늘 다녀옴'), findsOneWidget);

    // 9. 설정
    await open(tester, find.byTooltip('설정'));
    expect(find.text('설정'), findsOneWidget);
    await open(tester, find.text('도시 바꾸기'));
    await open(tester, find.text('제주'));
    expect(find.text('도시를 제주(으)로 바꿨어요.'), findsOneWidget);
    await back(tester);
    expect(find.textContaining('캐릭터 · 제주'), findsOneWidget);

    // 채팅 (나중 자리)
    await open(tester, find.byTooltip('채팅'));
    expect(find.textContaining('친구 기능은 나중에'), findsOneWidget);
    await back(tester);
    expect(find.text('내 방'), findsOneWidget);
  });
}
