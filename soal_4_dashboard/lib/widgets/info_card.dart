import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  const InfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final Color cardColor = isDarkMode
        ? Colors.deepPurple.shade800
        : Colors.deepPurple.shade50;
    final Color iconColor = isDarkMode
        ? Colors.white70
        : Colors.deepPurple.shade900;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0),
      child: Card(
        elevation: 2,
        color: cardColor,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20.0,
            vertical: 12.0,
          ),
          leading: Icon(Icons.info, color: iconColor, size: 30),
          title: const Text(
            'Informasi Singkat',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: const Text(
            'Pengumpulan tugas Pemrograman Mobile diperpanjang hingga 20 Nov.',
            style: TextStyle(height: 1.4),
          ),
        ),
      ),
    );
  }
}
