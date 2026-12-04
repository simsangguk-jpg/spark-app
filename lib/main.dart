import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SparkApp());
}

class SparkApp extends StatelessWidget {
  const SparkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '오늘의 명언',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00FF88),
          surface: Color(0xFF1A1A1A),
        ),
      ),
      home: const MainStudioScreen(),
    );
  }
}

class QuoteItem {
  final String text;
  final String author;
  final String category;

  const QuoteItem({required this.text, required this.author, required this.category});
}

const List<QuoteItem> allQuotes = [
  QuoteItem(text: "지금 시작하는 게 가장 빠르다.", author: "현재에 안주하지 마라", category: "spark"),
  QuoteItem(text: "시작이 반이다. 나머지는 끈기다.", author: "망설이는 순간 시간은 흐른다", category: "spark"),
  QuoteItem(text: "위대한 일은 작은 시작에서 비롯된다.", author: "오늘의 한 걸음이 내일을 바꾼다", category: "spark"),
  QuoteItem(text: "꿈을 날짜와 함께 적으면 목표가 된다.", author: "목표를 잘게 나누면 계획이 된다", category: "spark"),
  QuoteItem(text: "동기부여는 시작하게 하고, 습관은 계속하게 한다.", author: "매일의 작은 행동이 차이를 만든다", category: "spark"),
  QuoteItem(text: "실패를 두려워하지 말고, 시도조차 안 함을 두려워하라.", author: "넘어지는 건 배움의 과정이다", category: "spark"),
  QuoteItem(text: "당신이 포기하고 싶을 때, 왜 시작했는지를 기억하라.", author: "끝까지 가는 자가 승리한다", category: "spark"),
  QuoteItem(text: "어제보다 나은 오늘을 만들어라.", author: "하루 1%의 성장이 1년 뒤 37배가 된다", category: "spark"),
  QuoteItem(text: "행동 없는 비전은 백일몽이고, 비전 없는 행동은 악몽이다.", author: "생각했으면 즉시 행동하라", category: "spark"),
  QuoteItem(text: "가장 어두운 밤도 언젠가는 끝나고 해는 뜬다.", author: "지금의 힘듦은 성장의 증거다", category: "spark"),
  QuoteItem(text: "기회는 준비된 자에게 찾아온다.", author: "기다리지 말고 스스로 기회를 만들어라", category: "spark"),
  QuoteItem(text: "성공은 매일 반복되는 작은 노력들의 합이다.", author: "오늘 하루에 집중하라", category: "spark"),
  QuoteItem(text: "남들과 다른 결과를 원한다면, 남들과 다르게 행동하라.", author: "익숙한 편안함을 벗어나라", category: "spark"),
  QuoteItem(text: "스스로 한계를 정하지 마라.", author: "당신이 생각하는 것보다 당신은 강하다", category: "spark"),
  QuoteItem(text: "집중은 다른 모든 것에 '아니오'라고 말하는 것이다.", author: "진짜 중요한 하나에 몰입하라", category: "spark"),
  QuoteItem(text: "내일 하겠다는 말은 하지 않겠다는 말과 같다.", author: "지금 당장 실행하라", category: "spark"),
  QuoteItem(text: "시간은 누구에게나 공평하지만, 가치는 쓰는 사람에 달렸다.", author: "금쪽같은 오늘을 낭비하지 마라", category: "spark"),
  QuoteItem(text: "어려움 속에 기회가 숨어 있다.", author: "장애물을 디딤돌로 삼아라", category: "spark"),
  QuoteItem(text: "스스로를 믿어라. 이미 시작한 당신은 대단하다.", author: "자신에 대한 믿음이 첫 번째 성공 비결이다", category: "spark"),
  QuoteItem(text: "오늘 흘린 땀방울이 내일의 자부심이 된다.", author: "후회 없는 오늘을 살아라", category: "spark"),
  QuoteItem(text: "단순함이 궁극의 정교함이다.", author: "레오나르도 다빈치", category: "famous"),
  QuoteItem(text: "여정 그 자체가 보상이다.", author: "스티브 잡스", category: "famous"),
  QuoteItem(text: "지옥을 걷고 있다면, 계속 전진하라.", author: "윈스턴 처칠", category: "famous"),
  QuoteItem(text: "인생은 속도가 아니라 방향이다.", author: "마하트마 간디", category: "famous"),
  QuoteItem(text: "나는 실패한 적이 없다. 단지 작동하지 않는 1만 가지 방법을 찾았을 뿐이다.", author: "토머스 에디슨", category: "famous"),
  QuoteItem(text: "어제와 똑같이 살면서 다른 미래를 기대하는 것은 미친 짓이다.", author: "알베르트 아인슈타인", category: "famous"),
  QuoteItem(text: "바람이 불지 않으면 노를 저어라.", author: "윈스턴 처칠", category: "famous"),
  QuoteItem(text: "미래를 예측하는 가장 좋은 방법은 미래를 창조하는 것이다.", author: "피터 드러커", category: "famous"),
  QuoteItem(text: "나를 죽이지 못하는 고통은 나를 더욱 강하게 만든다.", author: "프리드리히 니체", category: "famous"),
  QuoteItem(text: "위험을 감수하지 않는 것이 가장 큰 위험이다.", author: "마크 저커버그", category: "famous"),
  QuoteItem(text: "우리가 두려워해야 할 유일한 것은 두려움 그 자체다.", author: "프랭클린 루스벨트", category: "famous"),
  QuoteItem(text: "인생의 위대한 목표는 지식이 아니라 행동이다.", author: "토머스 헉슬리", category: "famous"),
  QuoteItem(text: "잠자는 동안에도 돈이 들어오는 방법을 찾지 못하면 죽을 때까지 일해야 한다.", author: "워런 버핏", category: "famous"),
  QuoteItem(text: "행동은 모든 성공의 가장 기본적인 열쇠다.", author: "파블로 피카소", category: "famous"),
  QuoteItem(text: "남의 시선에 갇혀 당신의 소중한 인생을 낭비하지 마라.", author: "스티브 잡스", category: "famous"),
  QuoteItem(text: "시작하기 위해 위대해질 필요는 없지만, 위대해지려면 시작해야 한다.", author: "레스 브라운", category: "famous"),
  QuoteItem(text: "생각하는 대로 살지 않으면 살아가는 대로 생각하게 된다.", author: "폴 부르제", category: "famous"),
  QuoteItem(text: "한 번 포기하는 법을 배우면 그것은 습관이 된다.", author: "빈스 롬바르디", category: "famous"),
  QuoteItem(text: "운명은 우연의 문제가 아니라 선택의 문제다.", author: "윌리엄 제닝스 브라이언", category: "famous"),
  QuoteItem(text: "행복은 이미 완성된 것이 아니라 당신의 행동에서 나온다.", author: "달라이 라마", category: "famous"),
  QuoteItem(text: "오늘 할 수 있는 일을 내일로 미루지 마라.", author: "벤자민 프랭클린", category: "famous"),
  QuoteItem(text: "도전은 삶을 흥미롭게 만들고, 극복은 삶을 의미 있게 만든다.", author: "조슈아 마린", category: "famous"),
  QuoteItem(text: "승자는 결코 멈추지 않고, 멈춘 자는 결코 승리하지 못한다.", author: "나폴레온 힐", category: "famous"),
  QuoteItem(text: "세상은 당신이 생각하는 것보다 당신의 행동에 훨씬 정직하게 반응한다.", author: "오프라 윈프리", category: "famous"),
  QuoteItem(text: "가장 큰 위험은 아무런 행동도 취하지 않는 것이다.", author: "제프 베이조스", category: "famous"),
];

class MainStudioScreen extends StatefulWidget {
  const MainStudioScreen({super.key});

  @override
  State<MainStudioScreen> createState() => _MainStudioScreenState();
}

class _MainStudioScreenState extends State<MainStudioScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentQuoteIndex = 0;
  String _selectedCategory = 'all';
  String _selectedColor = '#00FF88';
  String _selectedTextSize = 'large';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadWidgetSettings();
  }

  Future<void> _loadWidgetSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _selectedCategory = prefs.getString('widget_category') ?? 'all';
      _selectedColor = prefs.getString('widget_color') ?? '#00FF88';
      _selectedTextSize = prefs.getString('widget_text_size') ?? 'large';
    });
  }

  Future<void> _saveWidgetSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('widget_category', _selectedCategory);
    await prefs.setString('widget_color', _selectedColor);
    await prefs.setString('widget_text_size', _selectedTextSize);
    const platform = MethodChannel('com.sangguk.spark_app/widget');
    try {
      await platform.invokeMethod('updateWidgetSettings');
    } catch (_) {}
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('🎉 홈 화면 위젯에 맞춤 설정이 성공적으로 적용되었습니다!'),
          backgroundColor: Color(0xFF00FF88),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Color _getColorFromHex(String hex) {
    switch (hex) {
      case '#FFD700':
        return const Color(0xFFFFD700);
      case '#FFFFFF':
        return Colors.white;
      case '#00E5FF':
        return const Color(0xFF00E5FF);
      case '#00FF88':
      default:
        return const Color(0xFF00FF88);
    }
  }

  double _getPreviewFontSize() {
    switch (_selectedTextSize) {
      case 'normal':
        return 18;
      case 'xlarge':
        return 26;
      case 'large':
      default:
        return 22;
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredQuotes = _selectedCategory == 'all'
        ? allQuotes
        : allQuotes.where((q) => q.category == _selectedCategory).toList();
    final currentQuote = filteredQuotes.isNotEmpty
        ? filteredQuotes[_currentQuoteIndex % filteredQuotes.length]
        : allQuotes[0];
    return Scaffold(
      appBar: AppBar(
        title: const Text('오늘의 명언', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        centerTitle: true,
        backgroundColor: const Color(0xFF0D0D0D),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF00FF88),
          labelColor: const Color(0xFF00FF88),
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(icon: Icon(Icons.format_quote), text: "명언 감상"),
            Tab(icon: Icon(Icons.dashboard_customize), text: "위젯 맞춤 설정"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: const Color(0xFF141414),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF00FF88).withOpacity(0.3), width: 1.5),
                    ),
                    child: Column(
                      children: [
                        Text(
                          currentQuote.text,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF00FF88),
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          currentQuote.author,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _currentQuoteIndex++;
                      });
                    },
                    icon: const Icon(Icons.refresh, color: Colors.black),
                    label: const Text('다음 명언 보기', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00FF88),
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("📱 위젯 실시간 미리보기", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D0D0D),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Column(
                    children: [
                      Text(
                        currentQuote.text,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _getColorFromHex(_selectedColor),
                          fontSize: _getPreviewFontSize(),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        currentQuote.author,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white60, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text("1. 위젯에 표시할 문장 종류", style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildChoiceChip("전체 랜덤", 'all', _selectedCategory, (v) => setState(() => _selectedCategory = v)),
                    const SizedBox(width: 8),
                    _buildChoiceChip("행동 자극 문장", 'spark', _selectedCategory, (v) => setState(() => _selectedCategory = v)),
                    const SizedBox(width: 8),
                    _buildChoiceChip("유명인 명언", 'famous', _selectedCategory, (v) => setState(() => _selectedCategory = v)),
                  ],
                ),
                const SizedBox(height: 20),
                const Text("2. 위젯 글자 크기", style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildChoiceChip("보통 (18sp)", 'normal', _selectedTextSize, (v) => setState(() => _selectedTextSize = v)),
                    const SizedBox(width: 8),
                    _buildChoiceChip("크게 (22sp)", 'large', _selectedTextSize, (v) => setState(() => _selectedTextSize = v)),
                    const SizedBox(width: 8),
                    _buildChoiceChip("아주 크게 (26sp)", 'xlarge', _selectedTextSize, (v) => setState(() => _selectedTextSize = v)),
                  ],
                ),
                const SizedBox(height: 20),
                const Text("3. 위젯 텍스트 색상", style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _buildColorCircle('#00FF88', '네온 그린', const Color(0xFF00FF88)),
                    const SizedBox(width: 12),
                    _buildColorCircle('#FFD700', '골드 옐로우', const Color(0xFFFFD700)),
                    const SizedBox(width: 12),
                    _buildColorCircle('#FFFFFF', '화이트', Colors.white),
                    const SizedBox(width: 12),
                    _buildColorCircle('#00E5FF', '사이버 블루', const Color(0xFF00E5FF)),
                  ],
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _saveWidgetSettings,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00FF88),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: const Text(
                      '홈 화면 위젯에 지금 적용하기',
                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChoiceChip(String label, String value, String currentGroup, Function(String) onSelected) {
    final isSelected = currentGroup == value;
    return ChoiceChip(
      label: Text(label, style: TextStyle(color: isSelected ? Colors.black : Colors.white70, fontWeight: FontWeight.bold, fontSize: 13)),
      selected: isSelected,
      selectedColor: const Color(0xFF00FF88),
      backgroundColor: const Color(0xFF222222),
      onSelected: (_) => onSelected(value),
    );
  }

  Widget _buildColorCircle(String hex, String name, Color color) {
    final isSelected = _selectedColor == hex;
    return GestureDetector(
      onTap: () => setState(() => _selectedColor = hex),
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.white : Colors.transparent,
                width: 3,
              ),
              boxShadow: isSelected ? [BoxShadow(color: color.withOpacity(0.6), blurRadius: 10, spreadRadius: 2)] : [],
            ),
          ),
          const SizedBox(height: 6),
          Text(name, style: TextStyle(color: isSelected ? Colors.white : Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }
}
