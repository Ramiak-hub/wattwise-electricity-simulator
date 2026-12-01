import 'package:flutter/material.dart';

import 'page1.dart';

const Color kAppBarColor = Color(0xFF2588C8);

void main() => runApp(const WattWiseApp());

class WattWiseApp extends StatelessWidget {
  const WattWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WattWise',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: kAppBarColor),
        appBarTheme: const AppBarTheme(
          backgroundColor: kAppBarColor,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const Page1(),
    );
  }
}
