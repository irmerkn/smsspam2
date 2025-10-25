import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../data/message_repository.dart';
import '../models/message.dart';
import '../widgets/message_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late final TabController _tab = TabController(length: 2, vsync: this);
  final repo = MessageRepository();

  @override
  Widget build(BuildContext context) {
    final box = repo.box;
    return Scaffold(
      appBar: AppBar(
        title: const Text('SMS Spam Engelleme'),
        bottom: const TabBar(tabs: [Tab(text: 'Gelen'), Tab(text: 'Spam')]),
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<MessageModel> b, _) {
          final all = b.values.toList().cast<MessageModel>();
          final inbox = all.where((m) => !m.isSpam).toList().reversed.toList();
          final spams = all.where((m) => m.isSpam).toList().reversed.toList();
          return TabBarView(
            controller: _tab,
            children: [
              MessageList(messages: inbox),
              MessageList(messages: spams),
            ],
          );
        },
      ),
    );
  }
}