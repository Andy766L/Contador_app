import 'package:flutter/material.dart';
import 'package:andrea/core/theme/app_theme.dart';
import 'package:andrea/features/counter/presentation/pages/counter_page.dart';
import 'core/di/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const CounterPage(),
    );
  }
}