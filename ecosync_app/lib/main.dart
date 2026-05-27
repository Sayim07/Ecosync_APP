import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/app_state.dart';
import 'screens/main_navigation_layout.dart';
import 'theme/colors.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const EcoSyncApp(),
    ),
  );
}

class EcoSyncApp extends StatelessWidget {
  const EcoSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoSync Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: EcoSyncColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: EcoSyncColors.primary,
          primary: EcoSyncColors.primary,
          secondary: EcoSyncColors.secondary,
          surface: EcoSyncColors.surface,
          error: EcoSyncColors.error,
        ),
      ),
      home: const MainNavigationLayout(),
    );
  }
}
