import 'package:material_ui/material_ui.dart';

import '../../app/app_scope.dart';
import '../../app/routes.dart';
import '../../app/theme.dart';
import '../../domain/profile/profile.dart';

/// 1. 시작 화면: 처음 한 번만 나와요. 캐릭터(남자/여자)와 도시를 골라요.
class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  Gender? _gender;
  String? _city;

  void _start() {
    AppScope.of(context).startGame(_gender!, _city!);
    Navigator.pushReplacementNamed(context, AppRoutes.room);
  }

  @override
  Widget build(BuildContext context) {
    final ready = _gender != null && _city != null;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 24),
            const Icon(Icons.cloud, size: 72, color: PaperColors.sky),
            const Text(
              '구름서랍',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('오늘의 날씨를 모아 내 방을 꾸며요', textAlign: TextAlign.center),
            const SizedBox(height: 32),
            const Text(
              '캐릭터를 골라요',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final g in Gender.values)
                  ChoiceChip(
                    label: Text(g.label),
                    avatar: Icon(g == Gender.male ? Icons.face : Icons.face_3),
                    selected: _gender == g,
                    onSelected: (_) => setState(() => _gender = g),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              '사는 도시를 골라요',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final c in kCities)
                  ChoiceChip(
                    label: Text(c),
                    selected: _city == c,
                    onSelected: (_) => setState(() => _city = c),
                  ),
              ],
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: ready ? _start : null,
              child: const Text('시작하기'),
            ),
          ],
        ),
      ),
    );
  }
}
