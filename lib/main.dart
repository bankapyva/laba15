import 'package:flutter/material.dart';
import 'function_calculator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KN-33: Maksym\'s last Flutter App',
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  final FunctionCalculator calculator = FunctionCalculator();

  void _incrementCounter() {
    setState(() {
      _counter += 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double y = calculator.calculate(_counter.toDouble());

    return Scaffold(
      appBar: AppBar(
        title: const Text("KN-33: Maksym's last Flutter App"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('x = $_counter', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text('y = $y', style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        child: const Icon(Icons.mouse),
      ),
    );
  }
}
