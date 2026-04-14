import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isSoundOn = false;
  int _highScore = 3500;
  bool _isAutoSaveOn = false;
  double _volume = 0.5;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isSoundOn = prefs.getBool('isSoundOn') ?? false;
      _highScore = prefs.getInt('highScore') ?? 3500;
      _isAutoSaveOn = prefs.getBool('isAutoSaveOn') ?? false;
      _volume = prefs.getDouble('volume') ?? 0.5;
    });
  }

  Future<void> _saveSetting(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) await prefs.setBool(key, value);
    if (value is int) await prefs.setInt(key, value);
    if (value is double) await prefs.setDouble(key, value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cấu hình game đố vui'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Cấu hình âm thanh
            CheckboxListTile(
              title: Text("Âm thanh"),
              secondary: Icon(Icons.volume_up),
              value: _isSoundOn,
              onChanged: (value) {
                setState(() => _isSoundOn = value!);
                _saveSetting('isSoundOn', value);
              },
            ),
            // Hiển thị điểm cao
            ListTile(
              leading: Icon(Icons.emoji_events),
              title: Text("Điểm cao nhất"),
              trailing: Text("$_highScore",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ),
            // Cấu hình tự động lưu
            CheckboxListTile(
              title: Text("Tự động lưu game"),
              secondary: Icon(Icons.save),
              value: _isAutoSaveOn,
              onChanged: (value) {
                setState(() => _isAutoSaveOn = value!);
                _saveSetting('isAutoSaveOn', value);
              },
            ),
            // Thanh gạt âm lượng
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text("Âm lượng hệ thống"),
                ),
                Slider(
                  value: _volume,
                  onChanged: (value) {
                    setState(() => _volume = value);
                  },
                  onChangeEnd: (value) {
                    _saveSetting('volume', value);
                  },
                ),
              ],
            ),
            // Nút "Bắt đầu chơi" đã được xóa bỏ hoàn toàn ở đây
          ],
        ),
      ),
    );
  }
}