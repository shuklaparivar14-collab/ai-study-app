import 'package:material_ui/material_ui.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),
      appBar: AppBar(
        title: const Text(
          'Your Entire Learning Universe',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome back.',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your personal AI-powered learning space.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            _buildFeatureCard(
              'AI Brain',
              'Your intelligent learning companion.',
              Icons.psychology,
            ),
            _buildFeatureCard(
              'Revision Engine',
              'Adaptive revision and mastery tracking.',
              Icons.auto_awesome,
            ),
            _buildFeatureCard(
              'AI Whiteboard',
              'Interactive visual learning workspace.',
              Icons.draw,
            ),
            _buildFeatureCard(
              'Practice Centre',
              'Tests, quizzes and flashcards.',
              Icons.quiz,
            ),
            _buildFeatureCard(
              'Focus Guardian',
              'Manage focused study sessions.',
              Icons.center_focus_strong,
            ),
            _buildFeatureCard(
              'Performance Analytics',
              'Understand your learning progress.',
              Icons.insights,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    String title,
    String subtitle,
    IconData icon,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 3,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(
          icon,
          size: 34,
          color: Colors.deepPurple,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}