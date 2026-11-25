import 'package:flutter/material.dart';

class TabPage extends StatelessWidget {
  const TabPage({super.key});

  @override
  Widget build(BuildContext context) {
    // DefaultTabController mengatur jumlah tab dan alur perpindahannya (Halaman 72)[cite: 72]
    return DefaultTabController(
      length: 3, //[cite: 72]
      child: Column(
        children: [
          // Widget TabBar (Halaman 72-73)[cite: 72, 73]
          const TabBar(
            labelColor: Colors.blue,
            tabs: [
              Tab(icon: Icon(Icons.directions_car), text: 'Car'), //[cite: 72]
              Tab(icon: Icon(Icons.directions_bike), text: 'Bike'), //[cite: 72]
              Tab(icon: Icon(Icons.directions_boat), text: 'Boat'), //[cite: 72]
            ],
          ),
          // Widget TabBarView (Halaman 72-73)[cite: 72, 73]
          const Expanded(
            child: TabBarView(
              children: [
                Center(child: Text('Car Tab')), //[cite: 73]
                Center(child: Text('Bike Tab')), //[cite: 73]
                Center(child: Text('Boat Tab')), //[cite: 73]
              ],
            ),
          ),
        ],
      ),
    );
  }
}