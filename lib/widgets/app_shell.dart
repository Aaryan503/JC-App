import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_app/widgets/bottom_navbar.dart';

class AppShell extends StatelessWidget {
  final Widget child;

  const AppShell({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final currentLocation = GoRouter.of(context).routerDelegate.currentConfiguration.uri.path;
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavBar(currentLocation: currentLocation),
      extendBody: true,
    );
  }
}

