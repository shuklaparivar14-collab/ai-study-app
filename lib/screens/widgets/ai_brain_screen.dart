
import 'package:material_ui/material_ui.dart';

class AIBrainScreen extends StatefulWidget {
  const AIBrainScreen({super.key});

  @override
  State<AIBrainScreen> createState() => _AIBrainScreenState();
}

class _AIBrainScreenState extends State<AIBrainScreen> {
  final TextEditingController _questionController =
      TextEditingController();

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),
      appBar: AppBar(
        title: const Text('AI Brain'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  const Icon(
                    Icons.psychology,
                    size: 64,
                    color: Colors.deepPurple,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Your AI Learning Companion',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Ask questions, explore concepts and '
                    'understand difficult topics.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15),
                  ),
                  const SizedBox(height: 28),
                  _feature(
                    Icons.menu_book,
                    'Concept Explorer',
                    'Understand topics step by step.',
                  ),
                  _feature(
                    Icons.picture_as_pdf,
                    'Document Intelligence',
                    'Work with your study materials.',
                  ),
                  _feature(
                    Icons.lightbulb_outline,
                    'Doubt Solver',
                    'Get explanations for difficult concepts.',
                  ),
                  _feature(
                    Icons.school,
                    'Personalised Learning',
                    'Connect learning with your study goals.',
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _questionController,
                      decoration: InputDecoration(
                        hintText: 'Ask your AI Brain...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: () {
                      if (_questionController.text.trim().isEmpty) {
                        return;
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'AI connection will be added next.',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.send),
                    color: Colors.deepPurple,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _feature(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.deepPurple,
          size: 30,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
      ),
    );
  }
}
