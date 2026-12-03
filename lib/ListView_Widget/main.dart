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
      home: Scaffold(
        body: ListView(
          physics: BouncingScrollPhysics(),
          // physics: AlwaysScrollableScrollPhysics(),
          children: [
            Container(
              width: 200,
              height: 400,
              decoration: BoxDecoration(
                color: Colors.red
              ),
            ),
            Container(
              width: 200,
              height: 400,
              decoration: BoxDecoration(color: Colors.green),
            ),
            Container(
              width: 200,
              height: 400,
              decoration: BoxDecoration(color: Colors.black),
            ),
            Container(
              width: 200,
              height: 400,
              decoration: BoxDecoration(color: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }
}
