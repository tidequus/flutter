import 'package:material_ui/material_ui.dart';

import '../../app/app_scope.dart';
import '../../domain/profile/profile.dart';

/// 9. 설정: 알림 시간, 도시 변경, 백업 내보내기와 불러오기.
/// 실제 알림 보내기와 백업 파일 만들기는 다음 단계에서 붙여요.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _notReady(BuildContext context) {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('백업 기능은 다음 단계에서 만들어요.')));
  }

  Future<void> _pickTime(BuildContext context) async {
    final game = AppScope.of(context);
    final p = game.profile!;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: p.notifyHour, minute: p.notifyMinute),
    );
    if (picked != null) game.setNotifyTime(picked.hour, picked.minute);
  }

  Future<void> _changeCity(BuildContext context) async {
    final game = AppScope.of(context);
    final city = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('도시 바꾸기 (일주일에 1번)'),
        children: [
          for (final c in kCities)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, c),
              child: Text(c == game.profile!.city ? '$c (지금 도시)' : c),
            ),
        ],
      ),
    );
    if (city == null || !context.mounted) return;
    final ok = game.changeCity(city);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? '도시를 $city(으)로 바꿨어요.' : '도시는 일주일에 한 번만 바꿀 수 있어요.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = AppScope.of(context).profile!;
    final time =
        '${p.notifyHour.toString().padLeft(2, '0')}:${p.notifyMinute.toString().padLeft(2, '0')}';
    return Scaffold(
      appBar: AppBar(title: const Text('설정')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('날씨 알림 시간'),
            subtitle: Text(time),
            onTap: () => _pickTime(context),
          ),
          ListTile(
            leading: const Icon(Icons.location_city),
            title: const Text('도시 바꾸기'),
            subtitle: Text(p.city),
            onTap: () => _changeCity(context),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.upload_file),
            title: const Text('백업 내보내기'),
            subtitle: const Text('기록과 사진을 파일 하나로 저장해요'),
            onTap: () => _notReady(context),
          ),
          ListTile(
            leading: const Icon(Icons.download),
            title: const Text('백업 불러오기'),
            subtitle: const Text('새 폰에서 기록을 되살려요'),
            onTap: () => _notReady(context),
          ),
        ],
      ),
    );
  }
}
