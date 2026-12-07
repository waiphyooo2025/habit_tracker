// detail_screen.dart
import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final Map<String, dynamic> item;

  const DetailScreen({super.key, required this.item});

  Color? _parseColorHex(dynamic rawHex) {
    if (rawHex == null) return null;
    String cleanHex = rawHex.toString().replaceAll('#', '').trim();
    if (cleanHex.isEmpty) return null;
    if (cleanHex.length == 6) {
      cleanHex = 'FF$cleanHex';
    }
    try {
      return Color(int.parse('0x$cleanHex'));
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDone = item['isDone'] == true;
    final Color? habitColor = _parseColorHex(item['colorHex']);
    final Color appBarColor = const Color(0xFF1565C0);

    return Scaffold(
      appBar: AppBar(
        title: Text(item['title'] ?? 'Habit Details'),
        backgroundColor: appBarColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Chip & Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    if (habitColor != null) ...[
                      CircleAvatar(
                        radius: 8,
                        backgroundColor: habitColor,
                      ),
                      const SizedBox(width: 8),
                    ],
                    Chip(
                      label: Text(
                        item['category'] ?? 'General',
                        style: const TextStyle(color: Color(0xFF1565C0)),
                      ),
                      backgroundColor: Colors.blue.shade50,
                    ),
                  ],
                ),
                Chip(
                  label: Text(
                    isDone ? 'Completed' : 'In Progress',
                    style: TextStyle(
                      color: isDone
                          ? Colors.green.shade800
                          : Colors.orange.shade800,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  backgroundColor:
                      isDone ? Colors.green.shade100 : Colors.orange.shade100,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Title
            Text(
              item['title'] ?? '',
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Duration
            Row(
              children: [
                Icon(
                  Icons.timer_outlined,
                  size: 18,
                  color: habitColor ?? Colors.grey,
                ),
                const SizedBox(width: 6),
                Text(
                  item['duration'] ?? '10 minutes',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
            const Divider(height: 30),

            // Description
            const Text(
              'Description',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              item['description'] ?? 'No description provided.',
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const Spacer(),

            // Back to List Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: appBarColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Back to List',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}