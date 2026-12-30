import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
void main() => runApp(const TurfKeyApp());
class TurfKeyApp extends StatelessWidget {
  const TurfKeyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner:false,
    title:'Turf Key System',
    theme:ThemeData(
      brightness:Brightness.dark,
      scaffoldBackgroundColor:const Color(0xFF0B1220),
      colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xFF38BDF8),brightness:Brightness.dark),
      useMaterial3:true,
    ),
    home:const HomeScreen(),
  );
}
