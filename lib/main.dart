import 'package:flutter/material.dart';
import 'home_page.dart';
import '../models/feedback_item.dart';

void main() {
  runApp(const CampusFeedbackApp());
}

class CampusFeedbackApp extends StatefulWidget {
  const CampusFeedbackApp({super.key});

  @override
  State<CampusFeedbackApp> createState() => _CampusFeedbackAppState();
}

class _CampusFeedbackAppState extends State<CampusFeedbackApp> {
  // Daftar feedback tersimpan di memori
  final List<FeedbackItem> feedbacks = [];

  // Mode gelap/terang
  bool _isDarkMode = false;

  // Tambah feedback
  void addFeedback(FeedbackItem item) {
    setState(() => feedbacks.add(item));
  }

  // Hapus feedback
  void removeFeedback(FeedbackItem item) {
    setState(() => feedbacks.remove(item));
  }

  // Toggle dark mode
  void toggleDarkMode(bool value) {
    setState(() => _isDarkMode = value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Feedback',
      debugShowCheckedModeBanner: false,

      // 🔄 Mode terang/gelap otomatis
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,

      // 🌞 Tema terang
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primaryColor: const Color(0xFF415A77),
        scaffoldBackgroundColor: const Color(0xFFedf2f4),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF415A77),
          brightness: Brightness.light,
        ),
      ),

      // 🌙 Tema gelap
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF778DA9),
        scaffoldBackgroundColor: const Color(0xFF0B132B),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF778DA9),
          brightness: Brightness.dark,
        ),
      ),

      // 🏠 Halaman utama
      home: HomePage(
        feedbacks: feedbacks,
        onAdd: addFeedback,
        onRemove: removeFeedback,
        onThemeToggle: toggleDarkMode, // ✅ tambahan
        isDarkMode: _isDarkMode,       // ✅ tambahan
      ),
    );
  }
}
