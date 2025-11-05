import 'package:flutter/material.dart';
import 'models/feedback_item.dart';

class FeedbackDetailPage extends StatelessWidget {
  final FeedbackItem item;
  const FeedbackDetailPage({super.key, required this.item});

  Color _colorFor(FeedbackType t) {
    switch (t) {
      case FeedbackType.Apresiasi:
        return Colors.green;
      case FeedbackType.Saran:
        return Colors.orange;
      case FeedbackType.Keluhan:
      default:
        return Colors.red;
    }
  }

  IconData _iconFor(FeedbackType t) {
    switch (t) {
      case FeedbackType.Apresiasi:
        return Icons.thumb_up_alt_rounded;
      case FeedbackType.Saran:
        return Icons.lightbulb_rounded;
      case FeedbackType.Keluhan:
      default:
        return Icons.report_problem_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final jenisColor = _colorFor(item.jenis);
    const primaryColor = Color(0xFF415a77);

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text(
          'Detail Feedback',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 🔰 Header Card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: isDark ? jenisColor.withOpacity(0.2) : jenisColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: jenisColor.withOpacity(0.5), width: 1.5),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 38,
                    backgroundColor: jenisColor.withOpacity(0.15),
                    child: Icon(
                      _iconFor(item.jenis),
                      color: jenisColor,
                      size: 42,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    item.nama,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : primaryColor,
                    ),
                  ),
                  Text(
                    'NIM: ${item.nim}',
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Chip(
                    label: Text(
                      item.jenis.name.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    backgroundColor: jenisColor,
                    elevation: 2,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 🔹 Info Cards
            _buildInfoTile(
              context,
              'Fakultas',
              item.fakultas,
              Icons.school_rounded,
              borderColor: Colors.indigo.shade300,
            ),
            _buildInfoTile(
              context,
              'Fasilitas',
              item.fasilitas.isEmpty ? '-' : item.fasilitas.join(', '),
              Icons.apartment_rounded,
              borderColor: Colors.blueGrey.shade300,
            ),
            _buildInfoTile(
              context,
              'Nilai Kepuasan',
              '${item.nilai}/5',
              Icons.star_rounded,
              borderColor: Colors.amber.shade400,
            ),
            _buildInfoTile(
              context,
              'Pesan',
              item.tambahan.isEmpty ? '-' : item.tambahan,
              Icons.chat_bubble_outline_rounded,
              borderColor: Colors.teal.shade300,
            ),
            _buildInfoTile(
              context,
              'Setuju Syarat',
              item.setuju ? 'Ya ✅' : 'Tidak ❌',
              Icons.verified_user_rounded,
              borderColor: Colors.deepPurple.shade300,
            ),

            const SizedBox(height: 30),

            // 🔘 Tombol Aksi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context, false),
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text('Kembali'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red[600],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (_) => AlertDialog(
                          backgroundColor:
                          isDark ? const Color(0xFF2C2C2C) : const Color(0xFFF5F6FA),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          title: Text(
                            'Konfirmasi Hapus',
                            style: TextStyle(
                              color: isDark ? Colors.white : primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          content: Text(
                            'Apakah kamu yakin ingin menghapus feedback ini?',
                            style: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black87,
                            ),
                          ),
                          actionsAlignment: MainAxisAlignment.spaceBetween,
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: Text(
                                'Batal',
                                style: TextStyle(
                                  color: isDark ? Colors.white70 : primaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text(
                                'Hapus',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                      if (confirm == true) {
                        Navigator.pop(context, true);
                      }
                    },
                    icon: const Icon(Icons.delete_forever_rounded),
                    label: const Text('Hapus'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔧 Helper untuk card info adaptif dengan mode gelap
  Widget _buildInfoTile(
      BuildContext context,
      String title,
      String value,
      IconData icon, {
        Color borderColor = Colors.grey,
      }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2B2B) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor.withOpacity(0.6), width: 1.3),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF415a77)),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        subtitle: Text(
          value,
          style: TextStyle(
            fontSize: 15,
            color: isDark ? Colors.white70 : Colors.black54,
            height: 1.3,
          ),
        ),
      ),
    );
  }
}
