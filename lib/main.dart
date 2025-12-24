import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'features/stopwatch/view/stopwatch_page.dart';

void main() {
  runApp(const StopwatchApp());
}

class StopwatchApp extends StatelessWidget {
  const StopwatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stopwatch App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        textTheme: GoogleFonts.robotoTextTheme(),
      ),
      home: const StopwatchPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
