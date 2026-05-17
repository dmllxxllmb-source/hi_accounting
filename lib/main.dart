import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'presentation/pages/home_page.dart';

void main() {
  runApp(
    const ProviderScope(
      child: HiAccountingApp(),
    ),
  );
}

class HiAccountingApp extends StatelessWidget {
  const HiAccountingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '個人事業主向け会計アプリ',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
