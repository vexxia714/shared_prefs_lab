import 'package:flutter/material.dart';
import '../services/prefs_service.dart';

class PrefsSwitch extends StatefulWidget {
  final IconData icon;
  final String title;
  final String prefsKey;
  final ValueChanged<bool>? onChanged;

  const PrefsSwitch({
    super.key,
    required this.icon,
    required this.title,
    required this.prefsKey,
    this.onChanged,
  });

  @override
  State<PrefsSwitch> createState() => _PrefsSwitchState();
}

class _PrefsSwitchState extends State<PrefsSwitch> {
  bool _value = false;
  final PrefsService _prefs = PrefsService();

  @override
  void initState() {
    super.initState();
    _loadValue();
  }

  Future<void> _loadValue() async {
    final value = await _prefs.getBool(widget.prefsKey);
    if (mounted) {
      setState(() {
        _value = value ?? false;
      });
    }
  }

  Future<void> _toggleValue(bool value) async {
    await _prefs.setBool(widget.prefsKey, value);
    if (mounted) {
      setState(() {
        _value = value;
      });
      widget.onChanged?.call(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      secondary: Icon(widget.icon, color: Colors.deepPurple),
      title: Text(widget.title),
      value: _value,
      onChanged: _toggleValue,
    );
  }
}
