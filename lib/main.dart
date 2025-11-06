import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'constants/app_theme.dart';
import 'services/storage_service.dart';
import 'screens/scoring_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive for data persistence
  await StorageService.initialize();
  
  runApp(
    const ProviderScope(
      child: CrickViewApp(),
    ),
  );
}

class CrickViewApp extends StatelessWidget {
  const CrickViewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CrickView Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const ScoringScreen(),
    );
  }
}








