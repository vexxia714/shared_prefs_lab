import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'services/theme_service.dart';
import 'screens/home_screen.dart';

final themeProvider = ChangeNotifierProvider((ref) => ThemeService());

void main() {
  runApp(
    ProviderScope(
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeService = ref.watch(themeProvider);

    return MaterialApp(
      title: 'SharedPreferences Lab',
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: themeService.currentTheme,
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
