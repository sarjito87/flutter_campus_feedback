import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF415A77);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bgColor = isDark ? const Color(0xFF1E1E1E) : const Color(0xFFf8f9fa);
    final cardColor = isDark ? const Color(0xFF2C2C2C) : Colors.white;
    final subTextColor = isDark ? Colors.white70 : Colors.black54;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text(
          'Tentang Aplikasi',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),

            // 🔷 Logo UIN — lebih besar
            Image.asset(
              'assets/images/logo.png',
              width: 130,
              height: 130,
              fit: BoxFit.contain,
            ),

            // 🔹 Teks Universitas — jarak lebih dekat
            const SizedBox(height: 8),
            Text(
              'Universitas Islam Negeri\nSulthan Thaha Saifuddin Jambi',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: isDark ? Colors.white : primaryColor,
                height: 1.2, // jarak antar baris lebih rapat
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Form Kepuasan Mahasiswa',
              style: TextStyle(
                color: subTextColor,
                fontSize: 14,
                letterSpacing: 0.5,
              ),
            ),

            const SizedBox(height: 30),

            // 🔹 Informasi pengembang
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  if (!isDark)
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                ],
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _InfoItem(
                    title: 'Nama Dosen Pengampu',
                    value: 'Ahmad Nasukha, S.Hum., M.S.I',
                    icon: Icons.person_outline_rounded,
                    isDark: isDark,
                  ),
                  const Divider(height: 28),
                  _InfoItem(
                    title: 'Mata Kuliah',
                    value: 'Pemrograman Mobile',
                    icon: Icons.phone_android_rounded,
                    isDark: isDark,
                  ),
                  const Divider(height: 28),
                  _InfoItem(
                    title: 'Nama Pengembang',
                    value: 'Adji Sarjito',
                    icon: Icons.code_rounded,
                    isDark: isDark,
                  ),
                  const Divider(height: 28),
                  _InfoItem(
                    title: 'Tahun Akademik',
                    value: '2025 / 2026',
                    icon: Icons.calendar_today_rounded,
                    isDark: isDark,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // 🔘 Tombol kembali
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                minimumSize: const Size(180, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 4,
              ),
              icon: const Icon(Icons.arrow_back_rounded),
              label: const Text(
                'Kembali',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),

            const SizedBox(height: 35),
          ],
        ),
      ),
    );
  }
}

// 🔧 Widget info item adaptif
class _InfoItem extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final bool isDark;

  const _InfoItem({
    required this.title,
    required this.value,
    required this.icon,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF415A77);
    final titleColor = isDark ? Colors.white70 : const Color(0xFF1B263B);
    final valueColor = isDark ? Colors.white : Colors.black87;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: primaryColor, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(
                      fontWeight: FontWeight.w600, color: titleColor)),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  color: valueColor,
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
