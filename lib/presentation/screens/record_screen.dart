import 'package:material_ui/material_ui.dart';

import '../../app/app_scope.dart';
import '../../app/routes.dart';
import '../../domain/diary/diary_entry.dart';

/// 4. 기록하기: 기분을 고르고 메모를 적고, 사진을 하루 1장 붙여요.
/// 사진 고르기는 다음 단계에서 붙여요. 지금은 폴라로이드 자리만 있어요.
class RecordScreen extends StatefulWidget {
  const RecordScreen({super.key});

  @override
  State<RecordScreen> createState() => _RecordScreenState();
}

class _RecordScreenState extends State<RecordScreen> {
  final _memo = TextEditingController();
  Mood? _mood;
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final entry = AppScope.of(context).todayEntry;
    if (entry != null) {
      _mood = entry.mood;
      _memo.text = entry.memo;
    }
  }

  @override
  void dispose() {
    _memo.dispose();
    super.dispose();
  }

  void _save() {
    AppScope.of(context).saveEntry(mood: _mood!, memo: _memo.text.trim());
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('오늘을 기록했어요. 화분에 물을 줬어요.')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final game = AppScope.of(context);
    final day = game.today;
    return Scaffold(
      appBar: AppBar(
        title: const Text('기록하기'),
        actions: [
          IconButton(
            tooltip: '달력 보기',
            icon: const Icon(Icons.calendar_month),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.calendar),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            '${day.month}월 ${day.day}일 · ${game.profile!.city}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const Text('오늘 기분은 어땠나요?'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final m in Mood.values)
                ChoiceChip(
                  label: Text(m.label),
                  selected: _mood == m,
                  onSelected: (_) => setState(() => _mood = m),
                ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _memo,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: '오늘 있었던 일을 적어요',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Transform.rotate(
              angle: 0.04,
              child: Container(
                width: 170,
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 4),
                  ],
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Container(
                  height: 150,
                  color: Colors.black12,
                  alignment: Alignment.center,
                  child: const Text(
                    '사진 1장\n(다음 단계에서 붙여요)',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _mood == null ? null : _save,
            child: const Text('저장하기'),
          ),
        ],
      ),
    );
  }
}
