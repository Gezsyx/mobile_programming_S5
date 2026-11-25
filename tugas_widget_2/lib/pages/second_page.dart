import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('24090093')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Halaman Kedua (Second Page)',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Menghapus halaman dari stack (Halaman 76)[cite: 76]
                Navigator.pop(context);
              },
              child: const Text('Kembali (Navigator.pop)'),
            ),
          ],
        ),
      ),
    );
  }
}
