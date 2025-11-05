import 'package:flutter/material.dart';
import 'feedback_form_page.dart';
import 'feedback_list_page.dart';
import 'about_page.dart';
import '../models/feedback_item.dart';

class HomePage extends StatelessWidget {
  final List<FeedbackItem> feedbacks;
  final void Function(FeedbackItem) onAdd;
  final void Function(FeedbackItem) onRemove;
  final void Function(bool) onThemeToggle;
  final bool isDarkMode;

  const HomePage({
    super.key,
    required this.feedbacks,
    required this.onAdd,
    required this.onRemove,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.primaryColor;
    final secondaryColor = isDarkMode ? Colors.grey[400]! : const Color(0xFF778DA9);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                width: 130,
                height: 130,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 24),
              Text(
                'CAMPUS FEEDBACK',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Berikan pendapat dan saranmu untuk meningkatkan kualitas layanan kampus 💬',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: theme.colorScheme.onSurface),
              ),

              const SizedBox(height: 30),

              // 🌙 Toggle Dark Mode
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode, color: primaryColor),
                  const SizedBox(width: 10),
                  Switch(
                    value: isDarkMode,
                    onChanged: onThemeToggle,
                    activeColor: primaryColor,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              _buildMainButton(
                context,
                text: 'Isi Formulir Feedback',
                icon: Icons.feedback_outlined,
                color: primaryColor,
                onPressed: () async {
                  final result = await Navigator.push<FeedbackItem>(
                    context,
                    MaterialPageRoute(builder: (_) => const FeedbackFormPage()),
                  );
                  if (result != null) {
                    onAdd(result);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Feedback berhasil disimpan!')),
                    );
                  }
                },
              ),

              const SizedBox(height: 16),

              _buildMainButton(
                context,
                text: 'Lihat Daftar Feedback',
                icon: Icons.list_alt_rounded,
                color: primaryColor,
                onPressed: feedbacks.isEmpty
                    ? null
                    : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FeedbackListPage(
                        feedbacks: feedbacks,
                        onRemove: onRemove,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              _buildOutlineButton(
                context,
                text: 'Tentang Aplikasi',
                icon: Icons.info_outline_rounded,
                color: secondaryColor,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AboutPage()),
                  );
                },
              ),

              const SizedBox(height: 40),
              Divider(thickness: 1, color: secondaryColor),
              const SizedBox(height: 12),
              Text(
                '“Coding adalah seni memecahkan masalah dengan logika dan kreativitas.”',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  fontSize: 13,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainButton(
      BuildContext context, {
        required String text,
        required IconData icon,
        required Color color,
        required VoidCallback? onPressed,
      }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        minimumSize: const Size(240, 55),
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ).copyWith(
        overlayColor: WidgetStateProperty.all(color.withOpacity(0.2)),
      ),
      icon: Icon(icon, size: 22),
      label: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildOutlineButton(
      BuildContext context, {
        required String text,
        required IconData icon,
        required Color color,
        required VoidCallback? onPressed,
      }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: color, width: 1.8),
        foregroundColor: color,
        minimumSize: const Size(240, 55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      ).copyWith(
        overlayColor: WidgetStateProperty.all(color.withOpacity(0.1)),
      ),
      icon: Icon(icon, size: 22),
      label: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}
