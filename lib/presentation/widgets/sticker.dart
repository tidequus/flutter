import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';
import '../../domain/weather/weather.dart';

/// 다이어리 스티커처럼 살짝 기울어진 종이 카드. 방 안의 물건(창문, 화분 등)에 씁니다.
class StickerCard extends StatelessWidget {
  const StickerCard({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    this.subtitle,
    this.tilt = 0,
    this.onTap,
  });

  final String label;
  final String? subtitle;
  final IconData icon;
  final Color color;

  /// 기울기 (라디안). 0.03 정도면 살짝 기울어져요.
  final double tilt;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: tilt,
      child: Material(
        color: color,
        elevation: 3,
        shadowColor: Colors.black38,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 40, color: PaperColors.ink),
                const SizedBox(height: 8),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: PaperColors.ink,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      color: PaperColors.ink,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 날씨 아이템마다 쓰는 임시 아이콘과 색.
IconData itemIcon(WeatherItem item) => switch (item) {
  WeatherItem.sun => Icons.wb_sunny,
  WeatherItem.cloud => Icons.cloud,
  WeatherItem.raindrop => Icons.water_drop,
  WeatherItem.snowflake => Icons.ac_unit,
  WeatherItem.rareCloud => Icons.cloud_circle,
};

Color itemColor(WeatherItem item) => switch (item) {
  WeatherItem.sun => PaperColors.sun,
  WeatherItem.cloud => Colors.white,
  WeatherItem.raindrop => PaperColors.sky,
  WeatherItem.snowflake => const Color(0xFFE8F1F8),
  WeatherItem.rareCloud => PaperColors.lilac,
};
