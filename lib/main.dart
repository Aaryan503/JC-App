import 'package:flutter/material.dart';
import 'package:jc_app/router/app_router.dart';
import 'package:jc_app/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'JC App',
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
    );
  }
}
