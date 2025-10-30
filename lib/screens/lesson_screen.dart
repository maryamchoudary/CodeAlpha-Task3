import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LessonScreen extends StatefulWidget {
  final Map lesson;
  final String ttsCode;
  const LessonScreen({super.key, required this.lesson, required this.ttsCode});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  final FlutterTts tts = FlutterTts();
  List items = [];
  List learned = [];

  @override
  void initState() {
    super.initState();
    items = widget.lesson['items'] ?? [];
    loadLearned();
  }

  Future<void> loadLearned() async {
    final sp = await SharedPreferences.getInstance();
    learned = sp.getStringList('learned_${widget.ttsCode}') ?? [];
    setState((){});
  }

  Future<void> toggleLearned(String word) async {
    final sp = await SharedPreferences.getInstance();
    final key = 'learned_${widget.ttsCode}';
    final list = sp.getStringList(key) ?? [];
    if (list.contains(word)) {
      list.remove(word);
    } else {
      list.add(word);
    }
    await sp.setStringList(key, list);
    learned = list;
    setState((){});
  }

  Future<void> speak(String text) async {
    await tts.setLanguage(widget.ttsCode);
    await tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.lesson['title'] ?? 'Lesson')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (context, idx) {
          final it = items[idx];
          final isLearned = learned.contains(it['word']);
          return Card(
            child: ListTile(
              title: Text(it['word'] ?? ''),
              subtitle: Text(it['translation'] ?? ''),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(icon: const Icon(Icons.volume_up), onPressed: () => speak(it['word'])),
                IconButton(icon: Icon(isLearned ? Icons.check_circle : Icons.check_circle_outline), onPressed: () => toggleLearned(it['word'])),
              ]),
            ),
          );
        },
      ),
    );
  }
}
