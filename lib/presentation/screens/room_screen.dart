import 'package:material_ui/material_ui.dart';

import '../../app/app_scope.dart';
import '../../app/routes.dart';
import '../../app/theme.dart';
import '../../domain/profile/profile.dart';
import '../widgets/sticker.dart';

/// 2. 내 방: 앱을 켜면 보이는 화면. 창문, 구름서랍, 달력, 우편함, 화분이 있어요.
class RoomScreen extends StatelessWidget {
  const RoomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final game = AppScope.of(context);
    final profile = game.profile!;
    void go(String route) => Navigator.pushNamed(context, route);

    return Scaffold(
      appBar: AppBar(
        title: const Text('내 방'),
        leading: IconButton(
          tooltip: '채팅',
          icon: const Icon(Icons.chat_bubble_outline),
          onPressed: () => go(AppRoutes.chat),
        ),
        actions: [
          IconButton(
            tooltip: '설정',
            icon: const Icon(Icons.settings),
            onPressed: () => go(AppRoutes.settings),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: PaperColors.rose,
                child: Icon(
                  profile.gender == Gender.male ? Icons.face : Icons.face_3,
                  size: 36,
                  color: PaperColors.ink,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '${profile.gender.label} 캐릭터 · ${profile.city}\n'
                  '모은 아이템 ${game.inventory.total}개',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.85,
            children: [
              StickerCard(
                label: '창문',
                subtitle: game.receivedToday ? '오늘 받음' : '눌러서 열기',
                icon: Icons.window,
                color: PaperColors.sky,
                tilt: -0.03,
                onTap: () => go(AppRoutes.weather),
              ),
              StickerCard(
                label: '구름서랍',
                subtitle: '${game.inventory.total}개',
                icon: Icons.inventory_2,
                color: Colors.white,
                tilt: 0.02,
                onTap: () => go(AppRoutes.drawer),
              ),
              StickerCard(
                label: '책상 달력',
                subtitle: game.todayEntry == null ? '오늘 기록하기' : '오늘 기록함',
                icon: Icons.edit_calendar,
                color: PaperColors.sun,
                tilt: -0.02,
                onTap: () => go(AppRoutes.record),
              ),
              StickerCard(
                label: '우편함',
                subtitle: game.unreadMails > 0
                    ? '새 편지 ${game.unreadMails}통'
                    : null,
                icon: Icons.markunread_mailbox,
                color: PaperColors.rose,
                tilt: 0.03,
                onTap: () => go(AppRoutes.mailbox),
              ),
              StickerCard(
                label: '화분',
                subtitle: '${game.plantGrowth}단계',
                icon: Icons.local_florist,
                color: PaperColors.leaf,
                tilt: -0.01,
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '화분이 ${game.plantGrowth}단계까지 자랐어요. 기록하면 물을 줘요.',
                    ),
                  ),
                ),
              ),
              StickerCard(
                label: '여행 창문',
                subtitle: game.travelledToday ? '오늘 다녀옴' : '다른 도시 구경',
                icon: Icons.travel_explore,
                color: PaperColors.lilac,
                tilt: 0.02,
                onTap: () => go(AppRoutes.travel),
              ),
            ],
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () => go(AppRoutes.calendar),
            icon: const Icon(Icons.calendar_month),
            label: const Text('달력 보기'),
          ),
        ],
      ),
    );
  }
}
