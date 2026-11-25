import 'package:flutter/material.dart';

// Contoh Stateful Widget - Counter App (Halaman 68-69)[cite: 68, 69]
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0; // Data internal yang dapat berubah[cite: 68, 69]

  void _incrementCounter() {
    setState(() {
      _counter++; // setState memberi tahu Flutter untuk me-rebuild UI[cite: 68, 69]
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--; // setState memberi tahu Flutter untuk me-rebuild UI[cite: 68, 69]
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Counter: $_counter', // Widget dinamis[cite: 69]
            style: const TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 12),
          IconButton(onPressed: _incrementCounter, icon: Icon(Icons.add)),
          IconButton(onPressed: _decrementCounter, icon: Icon(Icons.minimize)),
        ],
      ),
    );
  }
}
