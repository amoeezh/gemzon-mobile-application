import 'package:flutter/material.dart';
import 'fooderhub_theme.dart';
import '../home.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final theme1 = FooderHubTheme.dark();
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: theme1,
      title: 'FooderHub',
      home: Home(),
    );
  }
}
