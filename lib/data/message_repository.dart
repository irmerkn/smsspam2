import 'package:hive/hive.dart';
import '../models/message.dart';

class MessageRepository {
  static const boxName = 'messages';
  Future<Box<MessageModel>> _open() async => Hive.isBoxOpen(boxName)
      ? Hive.box<MessageModel>(boxName)
      : await Hive.openBox<MessageModel>(boxName);

  Future<void> add(MessageModel m) async {
    final box = await _open();
    await box.add(m);
  }

  Box<MessageModel> get box => Hive.box<MessageModel>(boxName);

  Iterable<MessageModel> getAll() => box.values;

  Iterable<MessageModel> inbox() => getAll().where((m) => !m.isSpam);
  Iterable<MessageModel> spams() => getAll().where((m) => m.isSpam);
}