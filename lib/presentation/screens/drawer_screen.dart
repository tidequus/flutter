import 'package:material_ui/material_ui.dart';

import '../../app/app_scope.dart';
import '../../domain/weather/weather.dart';
import '../widgets/sticker.dart';

/// 6. 구름서랍: 모은 아이템을 보고, 같은 아이템 3개를 원하는 1개로 바꿔요.
class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  Future<void> _trade(BuildContext context, WeatherItem from) async {
    final game = AppScope.of(context);
    final to = await showDialog<WeatherItem>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text('${from.label} 3개를 무엇으로 바꿀까요?'),
        children: [
          for (final item in WeatherItem.tradable)
            if (item != from)
              SimpleDialogOption(
                onPressed: () => Navigator.pop(context, item),
                child: Text(item.label),
              ),
        ],
      ),
    );
    if (to == null) return;
    game.trade(from, to);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${from.label} 3개를 ${to.label} 1개로 바꿨어요.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final inventory = AppScope.of(context).inventory;
    return Scaffold(
      appBar: AppBar(title: const Text('구름서랍')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('모은 아이템 ${inventory.total}개'),
          const SizedBox(height: 8),
          for (final item in WeatherItem.values)
            Card(
              color: itemColor(item),
              child: ListTile(
                leading: Icon(itemIcon(item)),
                title: Text(item.label),
                subtitle: Text('${inventory.countOf(item)}개'),
                trailing: WeatherItem.tradable.contains(item)
                    ? TextButton(
                        onPressed: inventory.canTrade(item)
                            ? () => _trade(context, item)
                            : null,
                        child: const Text('3개 바꾸기'),
                      )
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}
