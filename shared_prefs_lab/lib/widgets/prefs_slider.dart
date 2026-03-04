import 'package:flutter/material.dart';
import '../services/prefs_service.dart';

class PrefsSlider extends StatefulWidget {
  final IconData icon;
  final String title;
  final String prefsKey;
  final double min;
  final double max;
  final int divisions;

  const PrefsSlider({
    super.key,
    required this.icon,
    required this.title,
    required this.prefsKey,
    required this.min,
    required this.max,
    required this.divisions,
  });

  @override
  State<PrefsSlider> createState() => _PrefsSliderState();
}

class _PrefsSliderState extends State<PrefsSlider> {
  double _value = 1.0;
  final PrefsService _prefs = PrefsService();

  @override
  void initState() {
    super.initState();
    _loadValue();
  }

  Future<void> _loadValue() async {
    final value = await _prefs.getDouble(widget.prefsKey);
    if (mounted) {
      setState(() {
        _value = value ?? 1.0;
      });
    }
  }

  Future<void> _onChanged(double value) async {
    await _prefs.setDouble(widget.prefsKey, value);
    if (mounted) {
      setState(() {
        _value = value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(widget.icon, color: Colors.deepPurple),
          title: Text(widget.title),
          subtitle: Text('${_value.toStringAsFixed(1)}'),
          trailing: Text('${widget.max.toStringAsFixed(1)}'),
          onTap: null,
          titleTextStyle: const TextStyle(fontWeight: FontWeight.w500),
          subtitleTextStyle: TextStyle(color: Colors.grey[600]),
          isThreeLine: false,
          dense: true,
          visualDensity: const VisualDensity(horizontal: 0, vertical: -2),
        ),
        Slider(
          value: _value,
          min: widget.min,
          max: widget.max,
          divisions: widget.divisions,
          onChanged: _onChanged,
        ),
      ],
    );
  }
}
