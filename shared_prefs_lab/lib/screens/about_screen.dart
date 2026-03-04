import 'package:flutter/material.dart';
import '../services/prefs_service.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final PrefsService _prefs = PrefsService();

  int launchCount = 0;
  String? firstInstallDate;
  String appVersion = "1.0.0";

  @override
  void initState() {
    super.initState();
    _loadAppInfo();
  }

  Future<void> _loadAppInfo() async {
    final count = await _prefs.getInt('app_launch_count') ?? 0;
    final installDate = await _prefs.getString('first_install_date');

    if (mounted) {
      setState(() {
        launchCount = count;
        firstInstallDate = installDate ?? "ไม่พบข้อมูล";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เกี่ยวกับแอป'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.settings, size: 100, color: Colors.deepPurple),
            const SizedBox(height: 16),
            const Text(
              'SharedPreferences Lab',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text('เวอร์ชัน $appVersion'),
            const SizedBox(height: 24),

            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_today),
                title: const Text('วันที่ติดตั้งครั้งแรก'),
                subtitle: Text(firstInstallDate ?? "กำลังโหลด..."),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.countertops),
                title: const Text('จำนวนครั้งที่เปิดแอป'),
                subtitle: Text('$launchCount ครั้ง'),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'แอปนี้พัฒนาเพื่อฝึกใช้งาน SharedPreferences\n'
              'จัดเก็บข้อมูลผู้ใช้ การตั้งค่า และข้อมูลแอป',
              textAlign: TextAlign.center,
            ),

            const Spacer(),

            const Text(
              '© 2026 vexxia714',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}