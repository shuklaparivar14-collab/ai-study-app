
import 'package:material_ui/material_ui.dart';

import 'screens/ai_whiteboard_screen.dart';

void main() {
  runApp(const AALearningApp());
}

class AALearningApp extends StatelessWidget {
  const AALearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AA Learning',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F7FC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6657E8),
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _openWhiteboard(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AIWhiteboardScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AA LEARNING',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                          color: Color(0xFF6657E8),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Welcome back.',
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 25,
                    backgroundColor: Color(0xFFEAE7FF),
                    child: Icon(
                      Icons.person_outline,
                      color: Color(0xFF6657E8),
                      size: 30,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              const Text(
                'Your Entire Learning Universe.',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF5546D8),
                      Color(0xFF9472F0),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.auto_awesome,
                      color: Colors.white,
                      size: 35,
                    ),
                    SizedBox(height: 15),
                    Text(
                      'Your AI Learning Companion',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Explore concepts, solve doubts and '
                      'discover new ways to learn.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Text(
                          'Explore AI Tutor',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 18,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Your Learning Space',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.12,
                children: [
                  const FeatureCard(
                    title: 'My Subjects',
                    subtitle: 'Subjects and chapters',
                    icon: Icons.menu_book_rounded,
                    color: Color(0xFF4388E8),
                  ),
                  const FeatureCard(
                    title: 'AI Tutor',
                    subtitle: 'Learn with intelligence',
                    icon: Icons.psychology_alt_rounded,
                    color: Color(0xFF9560D9),
                  ),
                  const FeatureCard(
                    title: 'Revision Studio',
                    subtitle: 'Remember more',
                    icon: Icons.auto_stories_rounded,
                    color: Color(0xFF16A68A),
                  ),
                  const FeatureCard(
                    title: 'Practice Centre',
                    subtitle: 'Quizzes and tests',
                    icon: Icons.quiz_rounded,
                    color: Color(0xFFE79A35),
                  ),
                  FeatureCard(
                    title: 'AI Whiteboard',
                    subtitle: 'Think visually',
                    icon: Icons.draw_rounded,
                    color: const Color(0xFFE16B91),
                    onTap: () => _openWhiteboard(context),
                  ),
                  const FeatureCard(
                    title: 'Focus Guardian',
                    subtitle: 'Stay concentrated',
                    icon: Icons.center_focus_strong,
                    color: Color(0xFF6474D8),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'Learn. Understand. Evolve.',
                  style: TextStyle(
                    color: Colors.black45,
                    fontSize: 13,
                    letterSpacing: 1,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            label: 'AI',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            label: 'Progress',
          ),
        ],
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const FeatureCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFFECEBF4),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: color,
              size: 32,
            ),
            const SizedBox(height: 13),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
