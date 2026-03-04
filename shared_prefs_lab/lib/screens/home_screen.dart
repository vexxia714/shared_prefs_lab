import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/prefs_service.dart';
import '../services/theme_service.dart';
import 'settings_screen.dart';
import 'profile_screen.dart';
import 'about_screen.dart';

final themeProvider =
    ChangeNotifierProvider((ref) => ThemeService());

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeService = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('SharedPreferences Lab'),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),

      // Drawer Menu
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person,
                        size: 40, color: Colors.deepPurple),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'SharedPrefs Demo',
                    style: TextStyle(
                        color: Colors.white, fontSize: 20),
                  ),
                  Text(
                    'Version 1.0.0',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('โปรไฟล์'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const ProfileScreen()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('การตั้งค่า'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const SettingsScreen()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('เกี่ยวกับ'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const AboutScreen()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.delete_forever),
              title: const Text('ลบข้อมูลทั้งหมด'),
              onTap: () async {
                final prefs = PrefsService();
                await prefs.clearAll();
                if (context.mounted) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(
                    content: Text('ลบข้อมูลทั้งหมดแล้ว'),
                  ));
                }
              },
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // App Launch Count
            FutureBuilder<int?>(
              future:
                  PrefsService().getInt('app_launch_count'),
              builder: (context, snapshot) {
                final count = snapshot.data ?? 0;
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        const Icon(Icons.countertops,
                            size: 40,
                            color: Colors.deepPurple),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'จำนวนครั้งที่เปิดแอป',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight:
                                      FontWeight.bold),
                            ),
                            Text('$count ครั้ง'),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            // User Name
            FutureBuilder<String?>(
              future: PrefsService().getString('userName'),
              builder: (context, snapshot) {
                final name =
                    snapshot.data ?? 'ผู้ใช้';
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.person),
                    title: const Text('ชื่อผู้ใช้'),
                    subtitle: Text(name),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            const Text(
              'ทดสอบการทำงาน SharedPreferences',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            ElevatedButton.icon(
              icon: const Icon(Icons.settings),
              label: const Text('ไปหน้าการตั้งค่า'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) =>
                        const SettingsScreen()),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton.icon(
              icon: const Icon(Icons.person),
              label: const Text('ไปหน้าโปรไฟล์'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) =>
                        const ProfileScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}