import 'package:easy_store/core/service_locator.dart';
import 'package:easy_store/core/theme.dart';
import 'package:easy_store/features/onboarding/onboarding_page.dart';
import 'package:flutter/material.dart';

void main() {
  setupDependencies();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Easy Store',
      theme: MaterialTheme(TextTheme()).light(),
      darkTheme: MaterialTheme(TextTheme()).dark(),
      home: OnBoardingPage(),
    );
  }
}
