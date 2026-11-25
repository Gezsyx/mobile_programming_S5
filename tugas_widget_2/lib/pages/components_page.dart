import 'package:flutter/material.dart';

class InteractiveComponentsPage extends StatefulWidget {
  const InteractiveComponentsPage({super.key});

  @override
  State<InteractiveComponentsPage> createState() => _InteractiveComponentsPageState();
}

class _InteractiveComponentsPageState extends State<InteractiveComponentsPage> {
  // Controller untuk mengelola input teks (Halaman 70-71)[cite: 70, 71]
  final TextEditingController _controller = TextEditingController();

  // State untuk DropdownButton (Halaman 71-72)[cite: 71, 72]
  String? _selectedItem = 'One';

  // Implementasi AlertDialog (Halaman 69-70)[cite: 69, 70]
  void _showAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Alert'), //[cite: 70]
          content: const Text('This is an alert dialog.'), //[cite: 70]
          actions: <Widget>[
            TextButton(
              child: const Text('OK'), //[cite: 70]
              onPressed: () {
                Navigator.of(context).pop(); //[cite: 70, 76]
              },
            ),
          ],
        );
      },
    );
  }

  // Implementasi SnackBar (Halaman 70)[cite: 70]
  void _showSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('This is a SnackBar'), //[cite: 70]
        duration: Duration(seconds: 2), //[cite: 70]
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Widget TextField (Halaman 70-71)[cite: 70, 71]
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Enter text', //[cite: 71]
              border: OutlineInputBorder(), //[cite: 71]
            ),
          ),
          const SizedBox(height: 16),

          // Widget DropdownButton (Halaman 71-72)[cite: 71, 72]
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Pilih Opsi DropDown:'),
              DropdownButton<String>(
                value: _selectedItem,
                items: <String>['One', 'Two', 'Three'].map((String value) { //[cite: 72]
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedItem = newValue; // Rebuild tampilan saat item dipilih[cite: 71, 72]
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Tombol Pemicu Dialog[cite: 69, 70]
          ElevatedButton(
            onPressed: () => _showAlertDialog(context),
            child: const Text('Tampilkan AlertDialog'),
          ),
          const SizedBox(height: 8),

          // Tombol Pemicu SnackBar[cite: 70]
          ElevatedButton(
            onPressed: () => _showSnackBar(context),
            child: const Text('Tampilkan SnackBar'),
          ),
          const SizedBox(height: 16),

          // Navigasi Halaman dengan Navigator (Halaman 76)[cite: 76]
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
            onPressed: () {
              Navigator.pushNamed(context, '/secondPage'); // Moving route via named routes[cite: 76]
            },
            child: const Text('Buka SecondPage (Navigator.pushNamed)'),
          ),
        ],
      ),
    );
  }
}