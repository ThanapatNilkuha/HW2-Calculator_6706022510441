import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatelessWidget {
  const CalculatorPage({super.key});

  Widget buildButton(String text) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: ElevatedButton(
        onPressed: () {},
        child: Text(
          text,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เครื่องคิดเลข - 6706022510441"),
      ),
      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.all(20),
            child: const Text(
              "0",
              style: TextStyle(fontSize: 48),
            ),
          ),

          const Divider(),

          Row(
            children: [
              Expanded(child: buildButton("7")),
              Expanded(child: buildButton("8")),
              Expanded(child: buildButton("9")),
              Expanded(child: buildButton("÷")),
            ],
          ),
          Row(
            children: [
              Expanded(child: buildButton("4")),
              Expanded(child: buildButton("5")),
              Expanded(child: buildButton("6")),
              Expanded(child: buildButton("×")),
            ],
          ),
          Row(
            children: [
              Expanded(child: buildButton("1")),
              Expanded(child: buildButton("2")),
              Expanded(child: buildButton("3")),
              Expanded(child: buildButton("-")),
            ],
          ),
          Row(
            children: [
              Expanded(child: buildButton("0")),
              Expanded(child: buildButton("%")),
              Expanded(child: buildButton("=")),
              Expanded(child: buildButton("+")),
            ],
          ),
          Row(
            children: [
              Expanded(child: buildButton("C")),
            ],
          ),
        ],
      ),
    );
  }
}
