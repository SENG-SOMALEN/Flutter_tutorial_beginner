import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(
        child: Scaffold(
          body: Column(
            children: [
              Align(
                alignment: AlignmentGeometry.topLeft,
                child: Text('Alig-TopLeft', style: TextStyle(fontSize: 16)),
              ),
              Align(
                alignment: AlignmentGeometry.topCenter,
                child: Text('Alig-TopCenter', style: TextStyle(fontSize: 16)),
              ),
              Align(
                alignment: AlignmentGeometry.topRight,
                child: Text('Alig-TopRight', style: TextStyle(fontSize: 16)),
              ),
              Align(
                alignment: AlignmentGeometry.bottomRight,
                child: Text('Alig-BottomRight', style: TextStyle(fontSize: 16)),
              ),
              Align(
                alignment: AlignmentGeometry.bottomCenter,
                child: Text('Alig-BottomCenter', style: TextStyle(fontSize: 16)),
              ),
              Align(
                alignment: AlignmentGeometry.bottomLeft,
                child: Text('Alig-BottomLeft', style: TextStyle(fontSize: 16)),
              )
            ],
          ),
        ),
      ),
    );
  }
}
