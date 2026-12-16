/// 우편함 편지 한 통 (보상 알림, 날씨 편지, 백업 알림).
class Mail {
  Mail({
    required this.id,
    required this.title,
    required this.body,
    required this.sentAt,
    this.read = false,
  });

  final String id;
  final String title;
  final String body;
  final DateTime sentAt;
  bool read;
}
