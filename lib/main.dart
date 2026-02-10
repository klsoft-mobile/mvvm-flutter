import 'package:flutter/material.dart';
import 'presentation/sl/NavigatorServiceLocator.dart';
import 'presentation/theme/AppTheme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MVVM Flutter',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: NavigatorServiceLocator.getAppNavigator().homeScreen(),
    );
  }
}
