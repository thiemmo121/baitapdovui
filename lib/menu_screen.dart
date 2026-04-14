import 'package:flutter/material.dart';
import 'game_screen.dart';
import 'settings_screen.dart';

class MenuScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("GAME ĐỐ VUI", style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold)),
            SizedBox(height: 50),

            // 1. Nút Bắt đầu chơi (vào thẳng trang game)
            _menuButton(context, "BẮT ĐẦU CHƠI", () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => GameScreen()));
            }),

            // 2. Nút Cấu hình (vào trang cấu hình)
            _menuButton(context, "CẤU HÌNH", () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsScreen()));
            }),

            // 3. Nút Thoát
            _menuButton(context, "THOÁT", () {
              // Lệnh thoát ứng dụng
            }),
          ],
        ),
      ),
    );
  }

  Widget _menuButton(BuildContext context, String title, VoidCallback action) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(
        onPressed: action,
        child: Text(title),
        style: ElevatedButton.styleFrom(fixedSize: Size(200, 50)),
      ),
    );
  }
}