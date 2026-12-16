import 'package:material_ui/material_ui.dart';

/// 종이 콜라주(다이어리 스티커) 느낌의 임시 색. 그림이 나오면 바꿉니다.
class PaperColors {
  PaperColors._();
  static const paper = Color(0xFFF7F1E3);
  static const ink = Color(0xFF4A3F35);
  static const sky = Color(0xFFBFD7EA);
  static const sun = Color(0xFFF6D186);
  static const leaf = Color(0xFFA8D5BA);
  static const rose = Color(0xFFF4B6B6);
  static const lilac = Color(0xFFD5C6E0);
}

ThemeData buildPaperTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF8DB3D9),
    surface: PaperColors.paper,
  );
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: PaperColors.paper,
    appBarTheme: const AppBarTheme(
      backgroundColor: PaperColors.paper,
      foregroundColor: PaperColors.ink,
      centerTitle: true,
    ),
  );
}
