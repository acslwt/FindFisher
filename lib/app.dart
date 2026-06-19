import 'package:flutter/material.dart';
import 'core/theme/anglr_theme.dart';
import 'core/router/app_router.dart';

class AnglrApp extends StatelessWidget {
  const AnglrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Anglr',
      theme: anglrTheme,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
