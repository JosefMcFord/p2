import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dashboard Mahasiswa',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy untuk kategori (GridView)
    final List<_CategoryItem> categories = [
      _CategoryItem(Icons.school, "Kelas"),
      _CategoryItem(Icons.assignment, "Tugas"),
      _CategoryItem(Icons.calendar_month, "Jadwal"),
      _CategoryItem(Icons.bar_chart, "Statistik"),
      _CategoryItem(Icons.chat, "Forum"),
      _CategoryItem(Icons.settings, "Pengaturan"),
    ];

    // Data dummy untuk aktivitas terbaru (ListTile)
    final List<_ActivityItem> activities = [
      _ActivityItem(
        title: "Mengumpulkan tugas Pemodelan Game",
        time: "Hari ini • 09.20",
        icon: Icons.check_circle,
      ),
      _ActivityItem(
        title: "Mengakses materi Pengolahan Citra",
        time: "Kemarin • 19.45",
        icon: Icons.menu_book,
      ),
      _ActivityItem(
        title: "Melihat nilai UTS Machine Learning",
        time: "2 hari lalu • 14.10",
        icon: Icons.grade,
      ),
      _ActivityItem(
        title: "Diskusi kelompok proyek akhir",
        time: "3 hari lalu • 16.30",
        icon: Icons.group,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: const Text(
          'Dashboard Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ======================
            // BAGIAN ATAS: KATEGORI
            // ======================
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Kategori',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[900],
                ),
              ),
            ),
            const SizedBox(height: 8),

            Expanded(
              flex: 2,
              child: GridView.builder(
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // minimal 2, di sini 3 supaya lebih rapat
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.9,
                ),
                itemBuilder: (context, index) {
                  final item = categories[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Kategori "${item.label}" ditekan'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            item.icon,
                            size: 32,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.label,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            // ==========================
            // BAGIAN TENGAH: CARD PROFIL
            // ==========================
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.primary.withOpacity(0.1),
                      child: Text(
                        'RA',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Rachmad Aditya',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Informatika • Semester 7',
                            style: TextStyle(fontSize: 13, color: Colors.grey),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'IPK Terakhir: 3.75   •   SKS: 120',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Detail profil belum tersedia'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      icon: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ============================
            // BAGIAN BAWAH: AKTIVITAS LIST
            // ============================
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Aktivitas Terakhir',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[900],
                ),
              ),
            ),
            const SizedBox(height: 8),

            Expanded(
              flex: 2,
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: activities.length,
                  separatorBuilder: (context, index) =>
                      const Divider(height: 0, indent: 16, endIndent: 16),
                  itemBuilder: (context, index) {
                    final act = activities[index];
                    return ListTile(
                      leading: Icon(
                        act.icon,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      title: Text(
                        act.title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: Text(
                        act.time,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.more_vert),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Detail Aktivitas'),
                              content: Text(act.title),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Tutup'),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================
// MODEL DATA SEDERHANA
// =====================

class _CategoryItem {
  final IconData icon;
  final String label;

  _CategoryItem(this.icon, this.label);
}

class _ActivityItem {
  final String title;
  final String time;
  final IconData icon;

  _ActivityItem({required this.title, required this.time, required this.icon});
}
