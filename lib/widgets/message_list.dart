import 'package:flutter/material.dart';
import '../models/message.dart';
import '../screens/detail_page.dart';

class MessageList extends StatelessWidget {
  final List<MessageModel> messages;
  const MessageList({super.key, required this.messages});

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) {
      return const Center(child: Text('Mesaj yok'));
    }
    return ListView.separated(
      itemCount: messages.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, i) {
        final m = messages[i];
        return ListTile(
          leading: CircleAvatar(child: Text(m.address.characters.take(2).join())),
          title: Text(m.address),
          subtitle: Text(m.body, maxLines: 3, overflow: TextOverflow.ellipsis),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(m.isSpam ? Icons.report : Icons.inbox),
              Text(m.score.toStringAsFixed(1)),
            ],
          ),
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => DetailPage(msg: m),
            ));
          },
        );
      },
    );
  }
}