import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:bakery_app/src/app/app_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      title: 'bakery_app',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        textTheme: GoogleFonts.dmSansTextTheme()
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}