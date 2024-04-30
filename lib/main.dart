import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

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
    return CustomPaint(
      painter: SpiderPaint(),
    );
  }
}
  
class SpiderPaint extends CustomPainter {
  
  @override
  void paint(Canvas canvas, Size size) {

    Paint paintLine = Paint()
      ..color = Colors.blue
      ..strokeWidth = 8.0;

    Offset center = size.center(Offset.zero);
    
    canvas.drawLine(center, center, paintLine);
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    return oldDelegate != this;
  }
}