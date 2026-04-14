import 'package:flutter/material.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  @override
  _GameScreenState createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // 1. Kho dữ liệu câu hỏi khổng lồ
  final List<Map<String, dynamic>> _sourceQuestions = [
    {'q': 'Thủ đô của Pháp là gì?', 'a': ['Paris', 'London', 'Berlin'], 'c': 0},
    {'q': 'Hành tinh nào gần Mặt trời nhất?', 'a': ['Trái đất', 'Sao Thủy', 'Sao Hỏa'], 'c': 1},
    {'q': 'Đơn vị đo cường độ dòng điện?', 'a': ['Volt', 'Ohm', 'Ampe'], 'c': 2},
    {'q': 'Số Pi bằng bao nhiêu?', 'a': ['3.14', '3.15', '3.16'], 'c': 0},
    {'q': 'Việt Nam có bao nhiêu tỉnh thành?', 'a': ['61', '62', '63'], 'c': 2},
    // Thêm thật nhiều câu hỏi vào đây...
  ];

  // 2. Danh sách các câu hỏi chưa chơi
  List<Map<String, dynamic>> _remainingQuestions = [];
  Map<String, dynamic>? _currentQuestion;
  int _score = 0;
  final _random = Random();

  @override
  void initState() {
    super.initState();
    _resetAndPick(); // Khởi tạo lần đầu
  }

  void _resetAndPick() {
    setState(() {
      // Nếu hết câu hỏi, nạp lại toàn bộ từ nguồn
      if (_remainingQuestions.isEmpty) {
        _remainingQuestions = List.from(_sourceQuestions);
      }

      // Chọn ngẫu nhiên 1 câu từ danh sách còn lại
      int randomIndex = _random.nextInt(_remainingQuestions.length);
      _currentQuestion = _remainingQuestions.removeAt(randomIndex);
      // Lệnh removeAt giúp xóa câu này khỏi danh sách chờ, đảm bảo không lặp lại
    });
  }

  void _checkAnswer(int index) {
    if (index == _currentQuestion!['c']) {
      _score += 10;
    }
    _resetAndPick(); // Chuyển sang câu hỏi ngẫu nhiên tiếp theo
  }

  @override
  Widget build(BuildContext context) {
    if (_currentQuestion == null) return Container();

    return Scaffold(
      appBar: AppBar(title: Text("Trò chơi Đố Vui")),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 20),
            Text("Điểm: $_score", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(_currentQuestion!['q'], style: TextStyle(fontSize: 20), textAlign: TextAlign.center),
            ),
            ...List.generate(_currentQuestion!['a'].length, (index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => _checkAnswer(index),
                    child: Text(_currentQuestion!['a'][index]),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}