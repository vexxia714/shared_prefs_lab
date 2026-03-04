import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/prefs_service.dart';
import '../services/theme_service.dart';
import '../widgets/settings_tile.dart';
import '../widgets/prefs_slider.dart';
import '../widgets/prefs_switch.dart';

final themeProvider = ChangeNotifierProvider((ref) => ThemeService());

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final PrefsService _prefs = PrefsService();

  @override
  Widget build(BuildContext context) {
    final themeService = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('การตั้งค่า'),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Theme Section
          _buildSectionHeader('การแสดงผล'),
          FutureBuilder<String?>(
            future: _prefs.getString('themeMode'),
            builder: (context, snapshot) {
              return SettingsTile(
                icon: Icons.brightness_6,
                title: 'ธีมแอป',
                trailing: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: snapshot.data ?? 'system',
                    items: const [
                      DropdownMenuItem(value: 'system', child: Text('ตามระบบ')),
                      DropdownMenuItem(value: 'light', child: Text('สว่าง')),
                      DropdownMenuItem(value: 'dark', child: Text('มืด')),
                    ],
                    onChanged: (value) async {
                      await _prefs.setString('themeMode', value ?? 'system');
                      themeService.setThemeMode(value ?? 'system');
                    },
                  ),
                ),
              );
            },
          ),
          PrefsSwitch(
            icon: Icons.system_update,
            title: 'ใช้ธีมตามระบบ',
            prefsKey: 'useSystemTheme',
            onChanged: (value) async {
              await _prefs.setBool('useSystemTheme', value);
              themeService.setUseSystemTheme(value);
            },
          ),
          PrefsSlider(
            icon: Icons.format_size,
            title: 'ขนาดตัวอักษร',
            prefsKey: 'fontSizeMultiplier',
            min: 0.8,
            max: 1.5,
            divisions: 14,
          ),
          PrefsSwitch(
            icon: Icons.animation,
            title: 'อนิเมชัน',
            prefsKey: 'animationsEnabled',
          ),

          const SizedBox(height: 32),

          // Notifications Section
          _buildSectionHeader('การแจ้งเตือน'),
          PrefsSwitch(
            icon: Icons.notifications,
            title: 'เปิดการแจ้งเตือน',
            prefsKey: 'notificationsEnabled',
          ),
          SettingsTile(
            icon: Icons.email,
            title: 'แจ้งเตือนทางอีเมล',
            trailing: Switch(
              value: true, // Mock
              onChanged: (value) {},
            ),
          ),
          PrefsSlider(
            icon: Icons.volume_up,
            title: 'ระดับเสียงแจ้งเตือน',
            prefsKey: 'volumeLevel',
            min: 0.0,
            max: 1.0,
            divisions: 10,
          ),

          const SizedBox(height: 32),

          // Language Section
          _buildSectionHeader('ภาษา'),
          FutureBuilder<String?>(
            future: _prefs.getString('language'),
            builder: (context, snapshot) {
              return SettingsTile(
                icon: Icons.language,
                title: 'ภาษาแอป',
                trailing: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: snapshot.data ?? 'th',
                    items: const [
                      DropdownMenuItem(value: 'th', child: Text('ไทย')),
                      DropdownMenuItem(value: 'en', child: Text('English')),
                    ],
                    onChanged: (value) =>
                        _prefs.setString('language', value ?? 'th'),
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 32),

          // Data Management
          _buildSectionHeader('จัดการข้อมูล'),
          SettingsTile(
            icon: Icons.backup,
            title: 'สำรองข้อมูล',
            trailing: const Icon(Icons.download),
            onTap: () async {
              // Backup logic
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('สำรองข้อมูลสำเร็จ')),
              );
            },
          ),
          SettingsTile(
            icon: Icons.restore,
            title: 'กู้คืนข้อมูล',
            trailing: const Icon(Icons.upload),
            onTap: () async {
              // Restore logic
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('กู้คืนข้อมูลสำเร็จ')),
              );
            },
          ),
          SettingsTile(
            icon: Icons.delete_forever,
            title: 'ลบข้อมูลทั้งหมด',
            trailing: const Icon(Icons.warning, color: Colors.red),
            onTap: () async {
              await showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('ยืนยันการลบ'),
                  content: const Text('ต้องการลบข้อมูลทั้งหมดหรือไม่?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('ยกเลิก'),
                    ),
                    TextButton(
                      onPressed: () async {
                        await _prefs.clearAll();
                        if (context.mounted) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('ลบข้อมูลทั้งหมดแล้ว')),
                          );
                        }
                      },
                      child:
                          const Text('ลบ', style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 32),

          // Debug Info
          _buildSectionHeader('ข้อมูล Debug'),
          FutureBuilder<Map<String, dynamic>>(
            future: _getDebugInfo(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const CircularProgressIndicator();
              }
              final data = snapshot.data!;
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Keys ทั้งหมด: ${data['keys'].length}'),
                      Text('ข้อมูล Settings: ${data['settingsSize']} bytes'),
                      Text('เปิดแอป: ${data['launchCount']} ครั้ง'),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, top: 32),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Text(title,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Future<Map<String, dynamic>> _getDebugInfo() async {
    final prefs = PrefsService();
    final keys = await prefs.getKeys();
    final settingsJson = await prefs.getString('app_settings') ?? '{}';
    final launchCount = await prefs.getInt('app_launch_count') ?? 0;

    return {
      'keys': keys.length,
      'settingsSize': settingsJson.length,
      'launchCount': launchCount,
    };
  }
}
