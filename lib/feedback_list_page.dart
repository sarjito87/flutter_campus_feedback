import 'package:flutter/material.dart';
import '../models/feedback_item.dart';
import '../feedback_detail_page.dart';

class FeedbackListPage extends StatelessWidget {
  final List<FeedbackItem> feedbacks;
  final void Function(FeedbackItem) onRemove;

  const FeedbackListPage({
    super.key,
    required this.feedbacks,
    required this.onRemove,
  });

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
    const primaryColor = Color(0xFF415A77);

    return Scaffold(
      backgroundColor:
      isDark ? const Color(0xFF1E1E1E) : const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text(
          'Daftar Feedback',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              showSearch(
                context: context,
                delegate: FeedbackSearchDelegate(feedbacks, onRemove),
              );
            },
          ),
        ],
      ),
      body: feedbacks.isEmpty
          ? Center(
        child: Text(
          'Belum ada feedback yang masuk 😕',
          style: TextStyle(
              color: isDark ? Colors.white70 : Colors.grey, fontSize: 16),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: feedbacks.length,
        itemBuilder: (context, index) {
          final item = feedbacks[index];
          final jenisColor = _colorFor(item.jenis);

          return Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF2C2C2C)
                  : Colors.white, // card bg
              borderRadius: BorderRadius.circular(12),
              border:
              Border.all(color: jenisColor.withOpacity(0.4), width: 1.2),
              boxShadow: isDark
                  ? []
                  : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ListTile(
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              leading: CircleAvatar(
                backgroundColor: jenisColor.withOpacity(0.15),
                child: Icon(_iconFor(item.jenis), color: jenisColor),
              ),
              title: Text(
                item.nama,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: isDark ? Colors.white : primaryColor,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 2),
                  Text(
                    '${item.fakultas} • Nilai: ${item.nilai}',
                    style: TextStyle(
                      fontSize: 13,
                      color:
                      isDark ? Colors.white70 : Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Chip(
                    label: Text(
                      item.jenis.name.toUpperCase(),
                      style: const TextStyle(
                          fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                    backgroundColor: jenisColor.withOpacity(0.1),
                    labelStyle: TextStyle(color: jenisColor),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: isDark ? Colors.white60 : Colors.grey,
              ),
              onTap: () async {
                final toDelete = await Navigator.push<bool?>(
                  context,
                  MaterialPageRoute(
                      builder: (_) => FeedbackDetailPage(item: item)),
                );
                if (toDelete == true) {
                  onRemove(item);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Feedback dihapus')),
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}

class FeedbackSearchDelegate extends SearchDelegate {
  final List<FeedbackItem> feedbacks;
  final void Function(FeedbackItem) onRemove;

  FeedbackSearchDelegate(this.feedbacks, this.onRemove);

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
  ThemeData appBarTheme(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ThemeData(
      brightness: isDark ? Brightness.dark : Brightness.light,
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF415A77),
        foregroundColor: Colors.white,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        hintStyle: TextStyle(color: Colors.white70),
      ),
    );
  }

  @override
  List<Widget> buildActions(BuildContext context) => [
    if (query.isNotEmpty)
      IconButton(
        icon: const Icon(Icons.clear, color: Colors.white),
        onPressed: () => query = '',
      ),
  ];

  @override
  Widget buildLeading(BuildContext context) => IconButton(
    icon: const Icon(Icons.arrow_back, color: Colors.white),
    onPressed: () => close(context, null),
  );

  @override
  Widget buildResults(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final results = feedbacks.where((f) {
      final q = query.toLowerCase();
      return f.nama.toLowerCase().contains(q) ||
          f.fakultas.toLowerCase().contains(q) ||
          f.jenis.name.toLowerCase().contains(q);
    }).toList();

    if (results.isEmpty) {
      return Center(
        child: Text(
          'Feedback tidak ditemukan 😕',
          style:
          TextStyle(color: isDark ? Colors.white70 : Colors.grey, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: results.length,
      itemBuilder: (context, index) {
        final item = results[index];
        final jenisColor = _colorFor(item.jenis);

        return Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: jenisColor.withOpacity(0.4), width: 1.2),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: jenisColor.withOpacity(0.15),
              child: Icon(_iconFor(item.jenis), color: jenisColor),
            ),
            title: Text(
              item.nama,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: isDark ? Colors.white : const Color(0xFF415A77),
              ),
            ),
            subtitle: Text(
              '${item.fakultas} • Nilai: ${item.nilai}',
              style: TextStyle(
                fontSize: 13,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
            trailing: Icon(Icons.arrow_forward_ios_rounded,
                size: 16, color: isDark ? Colors.white60 : Colors.grey),
            onTap: () async {
              final toDelete = await Navigator.push<bool?>(
                context,
                MaterialPageRoute(
                    builder: (_) => FeedbackDetailPage(item: item)),
              );
              if (toDelete == true) {
                onRemove(item);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Feedback dihapus')),
                );
                close(context, null);
              }
            },
          ),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) => buildResults(context);
}
