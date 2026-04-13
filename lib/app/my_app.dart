import 'package:flutter/material.dart';
import 'package:gazzer_assesment/app/config/themes/app_theme.dart';
import 'package:gazzer_assesment/core/routes/app_routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Top Albums',
      debugShowCheckedModeBanner: false,
      theme: darkTheme(),
      routerConfig: AppRoutes.router,
    );
  }
}
