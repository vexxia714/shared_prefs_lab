import 'package:flutter/material.dart';
import '../services/prefs_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _prefs = PrefsService();
  final _nameController = TextEditingController();
  final _bioController = TextEditingController();
  int _age = 25;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final name = await _prefs.getString('userName') ?? '';
    final bio = await _prefs.getString('userBio') ?? '';
    final age = await _prefs.getInt('userAge') ?? 25;

    if (mounted) {
      setState(() {
        _nameController.text = name;
        _bioController.text = bio;
        _age = age;
      });
    }
  }

  Future<void> _saveProfile() async {
    await _prefs.setString('userName', _nameController.text);
    await _prefs.setString('userBio', _bioController.text);
    await _prefs.setInt('userAge', _age);
    await _prefs.setBool('isProfileComplete', true);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('บันทึกโปรไฟล์สำเร็จ')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('โปรไฟล์'),
        actions: [
          TextButton(
            onPressed: _saveProfile,
            child: const Text('บันทึก'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Profile Header
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.deepPurple,
              child: const Icon(Icons.person, size: 80, color: Colors.white),
            ),
            const SizedBox(height: 24),
            
            // Name Field
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'ชื่อ-นามสกุล',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
              ),
            ),
            const SizedBox(height: 16),

            // Age Slider
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('อายุ:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Slider(
                  value: _age.toDouble(),
                  min: 18,
                  max: 80,
                  divisions: 62,
                  label: '$_age ปี',
                  onChanged: (value) {
                    setState(() {
                      _age = value.round();
                    });
                  },
                ),
                Text('อายุ: $_age ปี', style: const TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 16),

            // Bio Field
            TextFormField(
              controller: _bioController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'เกี่ยวกับตัวคุณ',
                prefixIcon: Icon(Icons.info_outline),
                alignLabelWithHint: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
              ),
            ),
            const SizedBox(height: 32),

            // Favorites Lists
            const Text('รายการโปรด:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            
            _buildFavoritesList('favoriteMovies', 'หนังโปรด', ['Oppenheimer', 'Dune 2']),
            const SizedBox(height: 16),
            _buildFavoritesList('favoriteSongs', 'เพลงโปรด', ['Blinding Lights', 'Levitating']),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildFavoritesList(String key, String title, List<String> items) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: items.map((item) => Chip(
                label: Text(item),
                deleteIcon: const Icon(Icons.close, size: 18),
                onDeleted: () {},
              )).toList(),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 18),
              label: const Text('เพิ่มรายการโปรด'),
            ),
          ],
        ),
      ),
    );
  }
}
