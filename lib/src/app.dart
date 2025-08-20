import 'package:error_handling/main.dart';
import 'package:error_handling/src/features/error_handling/presentation/error_handling_screen.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fehlerbehandlung Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ErrorHandlingPage(),
    );
  }
}
