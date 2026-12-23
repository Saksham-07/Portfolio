import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'core/routing/app_router.dart';

void main() {
  usePathUrlStrategy(); // so /retro and /isometric can be linked to directly
  runApp(const MyPortfolioApp());
}

class MyPortfolioApp extends StatelessWidget {
  const MyPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Saksham Bir Singh — Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        fontFamily: 'Archivo',
        useMaterial3: true,
      ),
      routerConfig: appRouter, // Uses GoRouter
    );
  }
}