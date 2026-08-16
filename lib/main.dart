import 'package:flutter/material.dart';

void main() {
  runApp(const TabBarDemo());
}

class TabBarDemo extends StatelessWidget {
  const TabBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 3, // 1. กำหนดจำนวน Tab ทั้งหมด = 3
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Tabs Demo'),
            bottom: const TabBar(
              // 2. สร้าง แถบ TabBar มี 3 ปุ่ม
              tabs: [
                Tab(icon: Icon(Icons.directions_car)),
                Tab(icon: Icon(Icons.directions_transit)),
                Tab(icon: Icon(Icons.directions_bike)),
              ],
            ),
          ),
          body: const TabBarView(
            // 3. สร้าง เนื้อหาใน TabBarView มี 3 หน้า (ลำดับต้องตรงกัน)
            children: [
              Icon(Icons.directions_car, size: 100),
              Icon(Icons.directions_transit, size: 100),
              Icon(Icons.directions_bike, size: 100),
            ],
          ),
        ),
      ), 
    ); // MaterialApp
  } // Widget
} // class