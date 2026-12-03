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
      home: MyCounterApp(),
    );
  }
}

// ## class StatefulWidget for create widget
class MyCounterApp extends StatefulWidget {
  const MyCounterApp({super.key});

  @override
  State<MyCounterApp> createState() => _MyAppState();
}

// ## class State for controller data and state widget
class _MyAppState extends State<MyCounterApp> {
  // This widget is the root of your application.

  int counter = 0;


  // ## initSatae() method
  @override
  void initState() {

    super.initState();

    print("Widget initialized");

    counter = 10;
  }

  // ## didChangeDependecies() method
  @override
  void didChangeDependencies() {

    super.didChangeDependencies();

    print("didChangeDependencies called");

  }

  @override
  void dispose() {

    super.dispose();

    
  }

  @override
  Widget build(BuildContext context) {

    print("widget is rebuild");

    return Scaffold(
      appBar: AppBar(title: Text('StateFul Widget'),),
      body: Center(
        child: Column(
          children: [
            Text(counter.toString(), style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                ElevatedButton(onPressed: (){
                  setState(() {
                    counter++;
                  });
                  print(counter);
                }, child: Text('Increment')),
                ElevatedButton(onPressed: (){
                  setState(() {
                    counter--;
                  });
                  print(counter);
                }, child: Text('Decrement'))
              ],
            )
          ],
        ),
      ),
    );
  }
}

