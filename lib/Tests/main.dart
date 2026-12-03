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
        body: Center(
          child: Column(
            children: [
              Align(
                alignment: Alignment.center,
                child: Text(
                  'Main Column',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Icon(Icons.star, color: Colors.blue),
                      Text('Star'),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.favorite, color: Colors.red),
                      Text('Star'),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.thumb_up, color: Colors.green),
                      Text('Star'),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Row with simple text'),
                  Icon(Icons.check, color: Colors.blue),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
