import 'package:flutter/material.dart';
import 'screens/language_select_screen.dart';
import 'widgets/theme.dart';

void main() {
  runApp(const LanguageApp());
}

class LanguageApp extends StatelessWidget {
  const LanguageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zinc & Yellow Language App',
      theme: AppTheme.theme, // ✅ now fully linked and working
      home: const LanguageSelectScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
