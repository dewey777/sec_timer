import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/salary_provider.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/counter_screen.dart';
import 'screens/summary_screen.dart';

void main() {
  runApp(const SecMoneyApp());
}

class SecMoneyApp extends StatelessWidget {
  const SecMoneyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SalaryProvider()..loadSettings(),
      child: MaterialApp(
        title: '급여 카운터',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2E7D32),
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
          fontFamily: 'Pretendard',
        ),
        home: const HomeScreen(),
        routes: {
          '/settings': (_) => const SettingsScreen(),
          '/counter': (_) => const CounterScreen(),
          '/summary': (_) => const SummaryScreen(),
        },
      ),
    );
  }
}
