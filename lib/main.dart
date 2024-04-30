import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: SpiderWebber(
          child: Center(
            child: Text('Hello World!'),
          ),
        ),
      ),
    );
  }
}

class SpiderWebber extends StatelessWidget {
  const SpiderWebber({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: SpiderPainter(),
      child: child,
    );
  }
  
  SpiderPainter() {
    
  }
}
