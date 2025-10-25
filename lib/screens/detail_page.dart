import 'package:flutter/material.dart';
import '../models/message.dart';

class DetailPage extends StatefulWidget {
  final MessageModel msg;
  const DetailPage({super.key, required this.msg});
  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.msg.address)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.msg.body),
            const SizedBox(height: 16),
            Row(
              children: [
                Chip(label: Text(widget.msg.isSpam ? 'Spam' : 'Gelen')),
                const SizedBox(width: 8),
                Text('Skor: ${widget.msg.score.toStringAsFixed(2)}'),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.check),
                    label: const Text('Spam Değil'),
                    onPressed: () async {
                      widget.msg.isSpam = false;
                      await widget.msg.save();
                      if (mounted) setState(() {});
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    icon: const Icon(Icons.report),
                    label: const Text('Spam Olarak İşaretle'),
                    onPressed: () async {
                      widget.msg.isSpam = true;
                      await widget.msg.save();
                      if (mounted) setState(() {});
                    },
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}