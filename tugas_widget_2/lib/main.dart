import 'package:flutter/material.dart';

import 'pages/counter_page.dart';
import 'pages/components_page.dart';
import 'pages/tab_page.dart';
import 'pages/second_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Manajemen & Navigasi State',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Navigasi berbasis Named Routes (Halaman 76)
      initialRoute: '/',
      routes: {
        '/': (context) => const MainPage(),
        '/secondPage': (context) => const SecondPage(),
      },
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex =
      0; // Mengelola indeks aktif BottomNavigationBar[cite: 73, 74]

  final List<Widget> _pages = [
    const CounterPage(),
    const InteractiveComponentsPage(),
    const TabPage(),
  ];

  // Implementasi BottomSheet (Halaman 74-75)[cite: 74, 75]
  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16),
          height: 200,
          child: Column(
            children: [
              const Text('This is a Bottom Sheet'), //[cite: 74]
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Menutup BottomSheet[cite: 74, 76]
                },
                child: const Text('Close'), //[cite: 74]
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fajar Abdul Aziz')),
      // Implementasi Drawer (Halaman 75-76)[cite: 75, 76]
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue), //[cite: 75]
              child: Text(
                'Fajar A.Ka Gezsyx', //[cite: 75]
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ), //[cite: 75]
              ),
            ),
            ListTile(
              title: const Text('Item 1'), //[cite: 75]
              onTap: () {
                Navigator.pop(context); //[cite: 75]
              },
            ),
            ListTile(
              title: const Text('Item 2'), //[cite: 75]
              onTap: () {
                Navigator.pop(context); //[cite: 75]
              },
            ),
          ],
        ),
      ),
      body: _pages[_currentIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showBottomSheet(context),
        child: const Icon(Icons.open_in_browser),
      ),
      // Implementasi BottomNavigationBar (Halaman 73-74)[cite: 73, 74]
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Counter',
          ), //[cite: 74]
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Komponen',
          ), //[cite: 74]
          BottomNavigationBarItem(
            icon: Icon(Icons.tab),
            label: 'TabBar',
          ), //[cite: 74]
        ],
        onTap: (index) {
          setState(() {
            _currentIndex =
                index; // Rebuild tampilan saat indeks berubah[cite: 73, 74]
          });
        },
      ),
    );
  }
}
