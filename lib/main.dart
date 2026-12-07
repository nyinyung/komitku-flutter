import 'package:flutter/material.dart';
import 'package:komitku/features/checklist/presentation/screens/home_screen.dart';

import 'core/theme/app_theme.dart';
import 'features/checklist/presentation/widgets/app_background.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

// import 'features/checklist/presentation/widgets/test_screen.dart';

void main() async {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Komitku',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      builder: (context, child) => AppBackground(child: child!),
      home: const Scaffold(body: HomeScreen()),
    );
  }
}
