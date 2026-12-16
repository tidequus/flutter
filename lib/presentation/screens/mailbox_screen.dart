import 'package:material_ui/material_ui.dart';

import '../../app/app_scope.dart';

/// 7. 우편함: 보상 알림, 날씨 편지, 백업 알림을 읽어요.
class MailboxScreen extends StatelessWidget {
  const MailboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final game = AppScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('우편함')),
      body: game.mails.isEmpty
          ? const Center(child: Text('아직 편지가 없어요.'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final mail in game.mails)
                  Card(
                    child: ListTile(
                      leading: Icon(mail.read ? Icons.drafts : Icons.mail),
                      title: Text(
                        mail.title,
                        style: TextStyle(
                          fontWeight: mail.read
                              ? FontWeight.normal
                              : FontWeight.bold,
                        ),
                      ),
                      onTap: () {
                        game.readMail(mail);
                        showDialog<void>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text(mail.title),
                            content: Text(mail.body),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('닫기'),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
    );
  }
}
