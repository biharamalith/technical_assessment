import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'screens/transaction_list_screen.dart';

void main() {
  runApp(
    // ProviderScope is required at the root to enable Riverpod across the app
    const ProviderScope(
      child: SmsFintechApp(),
    ),
  );
}

class SmsFintechApp extends StatelessWidget {
  const SmsFintechApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SMS Finance Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
        cardTheme: const CardThemeData(
          surfaceTintColor: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
        ),
      ),
      home: const TransactionListScreen(),
    );
  }
}
