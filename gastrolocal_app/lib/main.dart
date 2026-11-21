import 'package:flutter/material.dart';

void main() {
  runApp(const GastroLocalApp());
}

class GastroLocalApp extends StatelessWidget {
  const GastroLocalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GastroLocal',
      debugShowCheckedModeBanner: false,
      home: const Scaffold(
        body: Center(
          child: Text('Bienvenido a GastroLocal'),
        ),
      ),
    );
  }
}