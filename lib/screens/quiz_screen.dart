import 'dart:math';
import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  final String lesson;
  final String ttsCode;

  const QuizScreen({
    super.key,
    required this.lesson,
    required this.ttsCode,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final rnd = Random();
  int _currentIndex = 0;

  final List<Map<String, String>> _questions = [
    {'word': 'Hello', 'translation': 'Hola'},
    {'word': 'Thank you', 'translation': 'Gracias'},
    {'word': 'Goodbye', 'translation': 'Adiós'},
    {'word': 'Please', 'translation': 'Por favor'},
  ];

  void _nextQuestion() {
    setState(() {
      _currentIndex = (rnd.nextInt(_questions.length));
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Translate: ${q['word']}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                q['translation']!,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: _nextQuestion,
                icon: const Icon(Icons.refresh),
                label: const Text(
                  'Next Word',
                  style: TextStyle(fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
