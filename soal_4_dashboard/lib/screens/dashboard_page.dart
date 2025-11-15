import 'package:flutter/material.dart';
import '../widgets/category_grid.dart';
import '../widgets/info_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  // Data palsu untuk aktivitas terakhir
  final List<Map<String, dynamic>> activities = const [
    {'title': 'Anda login ke sistem', 'icon': Icons.login},
    {
      'title': 'Mengakses materi "State Management"',
      'icon': Icons.book_outlined,
    },
    {'title': 'Submit tugas Soal 3', 'icon': Icons.check_circle_outline},
    {'title': 'Mengubah foto profil', 'icon': Icons.person_outline},
    {'title': 'Menerima nilai kuis 1', 'icon': Icons.school_outlined},
    {'title': 'Logout', 'icon': Icons.logout},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard Mahasiswa')),
      // Kriteria: Komposisi Layout
      // Petunjuk: Gunakan Column
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Bagian Atas: GridView
          const CategoryGrid(),

          // 2. Bagian Tengah: Card Informasi
          const InfoCard(),

          // Judul untuk bagian bawah
          Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 12.0),
            child: Text(
              'Aktivitas Terakhir',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),

          // 3. Bagian Bawah: ListTile
          // Petunjuk: Gunakan Expanded
          Expanded(
            child: ListView.builder(
              itemCount: activities.length,
              // Padding agar sejajar dengan konten di atas
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemBuilder: (context, index) {
                final activity = activities[index];
                // Menggunakan Card + ListTile seperti Soal 3
                return Card(
                  elevation: 1.5,
                  margin: const EdgeInsets.only(bottom: 10.0),
                  child: ListTile(
                    leading: Icon(activity['icon']),
                    title: Text(activity['title']),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
