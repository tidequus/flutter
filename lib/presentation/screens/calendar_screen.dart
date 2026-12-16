import 'package:material_ui/material_ui.dart';

import '../../app/app_scope.dart';
import '../../app/theme.dart';
import '../../domain/diary/diary_entry.dart';

/// 5. 달력 보기: 지난 기록, 사진, 도시 도장을 한 달 단위로 봐요.
class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime? _month;

  void _show(DiaryEntry entry) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          '${entry.date.month}월 ${entry.date.day}일 · ${entry.mood.label}',
        ),
        content: Text(
          '${entry.memo.isEmpty ? '(메모 없음)' : entry.memo}\n\n도시 도장: ${entry.city}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('닫기'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final game = AppScope.of(context);
    final month = _month ?? DateTime(game.today.year, game.today.month);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final blanks = DateTime(month.year, month.month, 1).weekday % 7; // 일요일 시작

    return Scaffold(
      appBar: AppBar(title: const Text('달력 보기')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                tooltip: '이전 달',
                icon: const Icon(Icons.chevron_left),
                onPressed: () => setState(
                  () => _month = DateTime(month.year, month.month - 1),
                ),
              ),
              Text(
                '${month.year}년 ${month.month}월',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                tooltip: '다음 달',
                icon: const Icon(Icons.chevron_right),
                onPressed: () => setState(
                  () => _month = DateTime(month.year, month.month + 1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 7,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (final w in ['일', '월', '화', '수', '목', '금', '토'])
                Center(
                  child: Text(
                    w,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              for (var i = 0; i < blanks; i++) const SizedBox(),
              for (var d = 1; d <= daysInMonth; d++)
                _DayCell(
                  day: d,
                  entry: game.entryOf(DateTime(month.year, month.month, d)),
                  onTap: _show,
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '이번 달 기록 ${game.entries.where((e) => e.date.year == month.year && e.date.month == month.month).length}개',
          ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({required this.day, required this.entry, required this.onTap});

  final int day;
  final DiaryEntry? entry;
  final void Function(DiaryEntry) onTap;

  @override
  Widget build(BuildContext context) {
    final e = entry;
    return InkWell(
      onTap: e == null ? null : () => onTap(e),
      child: Container(
        margin: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: e == null ? null : PaperColors.sun,
          borderRadius: BorderRadius.circular(6),
        ),
        alignment: Alignment.center,
        child: Text('$day'),
      ),
    );
  }
}
