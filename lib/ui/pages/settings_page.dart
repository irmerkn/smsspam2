import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = true;
  bool autoUpdate = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2B3E50),
      appBar: AppBar(
        title: const Text('Ayarlar'),
        backgroundColor: const Color(0xFF34495E),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text(
              'Karanlık Tema',
              style: TextStyle(color: Colors.white),
            ),
            value: darkMode,
            onChanged: (val) => setState(() => darkMode = val),
          ),
          SwitchListTile(
            title: const Text(
              'USOM kara listesini otomatik güncelle',
              style: TextStyle(color: Colors.white),
            ),
            value: autoUpdate,
            onChanged: (val) => setState(() => autoUpdate = val),
          ),
        ],
      ),
    );
  }
}
