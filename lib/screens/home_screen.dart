import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy lessons — you can replace with real data
    final lessons = [
      {'title': 'Lesson 1: Basics', 'ttsCode': 'en-US'},
      {'title': 'Lesson 2: Phrases', 'ttsCode': 'es-ES'},
      {'title': 'Lesson 3: Greetings', 'ttsCode': 'fr-FR'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Language Learning'),
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: lessons.length,
        itemBuilder: (context, index) {
          final lesson = lessons[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                lesson['title']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.teal),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizScreen(
                      lesson: lesson['title']!,
                      ttsCode: lesson['ttsCode']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
