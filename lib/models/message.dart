import 'package:hive/hive.dart';
part 'message.g.dart';

@HiveType(typeId: 1)
class MessageModel extends HiveObject {
  @HiveField(0)
  String address;
  @HiveField(1)
  String body;
  @HiveField(2)
  DateTime timestamp;
  @HiveField(3)
  bool isSpam;
  @HiveField(4)
  double score;

  MessageModel({
    required this.address,
    required this.body,
    required this.timestamp,
    required this.isSpam,
    required this.score,
  });
}