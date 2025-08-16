import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ScoreScreen(),
    );
  }
}

class ScoreScreen extends StatelessWidget {
  const ScoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF8B3A6B),
      body: SafeArea(
        child: Stack(
          children: [
            // خلفية دوائر شفافة
            Positioned(
              top: 30,
              left: 20,
              child: _circleBackground(
                100,
                const Color.fromARGB(255, 233, 232, 234).withOpacity(0.3),
              ),
            ),
            Positioned(
              top: 50,
              right: 30,
              child: _circleBackground(
                80,
                const Color.fromARGB(255, 254, 254, 254).withOpacity(0.4),
              ),
            ),
            Positioned(
              top: 150,
              left: 40,
              child: _circleBackground(
                60,
                const Color.fromARGB(255, 228, 231, 227).withOpacity(0.3),
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // الصف العلوي
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () {},
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            'ABED QUIZ',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // دائرة النتيجة + الملخص
                Column(
                  children: [
                    // دائرة النتيجة مع تدرج وتوهج
                    // 4 دوائر متراكبة بدون توهج
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.4),
                            shape: BoxShape.circle,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text(
                                'Your Score',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                '100',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // الإحصائيات
                    Container(
                      width: screenWidth * 0.8,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFB26E9E), Color(0xFFE19A5C)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: GridView.count(
                        shrinkWrap: true,
                        crossAxisCount: 2,
                        childAspectRatio: 2.5,
                        children: const [
                          _StatItem("100%", "Completion", Colors.purple),
                          _StatItem(
                            "20",
                            "Total Question",
                            Colors.purpleAccent,
                          ),
                          _StatItem("13", "Correct", Colors.green),
                          _StatItem("07", "Wrong", Colors.red),
                        ],
                      ),
                    ),
                  ],
                ),

                // الأزرار
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _circleButton(
                            Icons.replay,
                            "Play Again",
                            Colors.brown,
                            () {},
                          ),
                          const SizedBox(width: 20),
                          _circleButton(
                            Icons.visibility,
                            "Review Answer",
                            Colors.amber,
                            () {},
                          ),
                          const SizedBox(width: 20),
                          _circleButton(
                            Icons.share,
                            "Share Score",
                            Colors.purple,
                            () {
                              Share.share(
                                "I scored 100 in the Quiz App! 🎉 Try it yourself!",
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _circleButton(
                            Icons.picture_as_pdf,
                            "Generate PDF",
                            Colors.orange,
                            () {},
                          ),
                          const SizedBox(width: 20),
                          _circleButton(Icons.home, "Home", Colors.pink, () {}),
                          const SizedBox(width: 20),
                          _circleButton(
                            Icons.leaderboard,
                            "Leaderboard",
                            Colors.grey,
                            () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// عنصر إحصائيات
class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _StatItem(this.value, this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}

// زر دائري
Widget _circleButton(
  IconData icon,
  String text,
  Color color,
  VoidCallback onTap,
) {
  return Column(
    children: [
      InkWell(
        onTap: onTap,
        child: CircleAvatar(
          radius: 28,
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
      ),
      const SizedBox(height: 4),
      Text(text, style: const TextStyle(color: Colors.white)),
    ],
  );
}

// دائرة خلفية شفافة
Widget _circleBackground(double size, Color color) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}
