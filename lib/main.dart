import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const SparkApp());
}

class SparkApp extends StatelessWidget {
  const SparkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SPARK',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
        primaryColor: const Color(0xFF00FF88),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00FF88),
          secondary: Color(0xFFFF334B),
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const TodaySparkScreen(),
    const QuoteMakerScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: const Color(0xFF141414),
        selectedItemColor: const Color(0xFF00FF88),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.bolt),
            label: '오늘의 스파크',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit_note),
            label: '명언 만들기',
          ),
        ],
      ),
    );
  }
}

class TodaySparkScreen extends StatefulWidget {
  const TodaySparkScreen({super.key});

  @override
  State<TodaySparkScreen> createState() => _TodaySparkScreenState();
}

class _TodaySparkScreenState extends State<TodaySparkScreen> {
  int streak = 3;
  bool isCompleted = false;
  Map<String, dynamic>? currentQuote;

  @override
  void initState() {
    super.initState();
    _loadQuote();
  }

  Future<void> _loadQuote() async {
    try {
      final String response = await rootBundle.loadString('assets/quotes.json');
      final List<dynamic> data = json.decode(response);
      final now = DateTime.now();
      final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
      setState(() {
        currentQuote = data[dayOfYear % data.length];
      });
    } catch (e) {
      setState(() {
        currentQuote = {
          "quote": "지금 시작하는 게 가장 빠르다.",
          "sub": "‘내일부터’를 외친 사람의 99%는 평생 시작하지 못했다.",
          "action": "망설이던 작업 창을 켜고 첫 줄 쓰기"
        };
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (currentQuote == null) {
      return const Center(child: CircularProgressIndicator(color: Color(0xFF00FF88)));
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'SPARK',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2.0,
                    color: Color(0xFF00FF88),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFFF334B), width: 1.2),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.local_fire_department, color: Color(0xFFFF334B), size: 18),
                      const SizedBox(width: 4),
                      Text(
                        '$streak일 연속 실천 중',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ],
                  ),
                )
              ],
            ),
            const Spacer(),
            Text(
              currentQuote!["quote"] ?? "",
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                height: 1.3,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              currentQuote!["sub"] ?? "",
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey[400],
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF181818),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '⚡ 오늘의 행동 미션',
                    style: TextStyle(color: Color(0xFF00FF88), fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    currentQuote!["action"] ?? "",
                    style: const TextStyle(fontSize: 15, color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: isCompleted
                    ? null
                    : () {
                        setState(() {
                          isCompleted = true;
                          streak += 1;
                        });
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00FF88),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  isCompleted ? '오늘의 실천 완료! 🔥' : '지금 5분 실천했다! (인증)',
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

class QuoteMakerScreen extends StatefulWidget {
  const QuoteMakerScreen({super.key});

  @override
  State<QuoteMakerScreen> createState() => _QuoteMakerScreenState();
}

class _QuoteMakerScreenState extends State<QuoteMakerScreen> {
  final TextEditingController _textController = TextEditingController(
    text: "현재에 안주하지 마라.\n더 높은 곳을 봐라.",
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              '나만의 명언 카드 만들기',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF00FF88), width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00FF88).withOpacity(0.15),
                      blurRadius: 20,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: Center(
                  child: Text(
                    _textController.text,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      height: 1.4,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _textController,
              maxLines: 2,
              onChanged: (val) => setState(() {}),
              decoration: InputDecoration(
                hintText: '자극이 되는 나만의 명언을 입력하세요',
                filled: true,
                fillColor: const Color(0xFF1E1E1E),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('위젯 및 배경화면용 카드로 저장되었습니다!')),
                  );
                },
                icon: const Icon(Icons.widgets_outlined, color: Colors.black),
                label: const Text(
                  '홈 화면 위젯 문구로 등록하기',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00FF88),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
