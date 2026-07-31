import 'package:flutter/material.dart';

class ResponsiveNavigationExample extends StatefulWidget {
  const ResponsiveNavigationExample({super.key});

  @override
  State<ResponsiveNavigationExample> createState() =>
      _ResponsiveNavigationExampleState();
}

class _ResponsiveNavigationExampleState
    extends State<ResponsiveNavigationExample> {
  int _index = 0;

  // รายการหน้าจอที่จะแสดงผลตาม index
  final List<Widget> _pages = const [
    Center(child: Text('หน้าแรก', style: TextStyle(fontSize: 24))),
    Center(child: Text('หน้าโปรไฟล์ (ฉัน)', style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive Navigation')),
      body: LayoutBuilder(
        builder: (context, c) {
          final isWide = c.maxWidth >= 700;

          // 1. จอกว้าง (>= 700): ใช้ NavigationRail ด้านซ้าย
          if (isWide) {
            return Row(
              children: [
                NavigationRail(
                  selectedIndex: _index,
                  onDestinationSelected: (i) => setState(() => _index = i),
                  labelType: NavigationRailLabelType.selected,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home),
                      label: Text('แรก'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.person),
                      label: Text('ฉัน'),
                    ),
                  ],
                ),
                const VerticalDivider(thickness: 1, width: 1),
                Expanded(child: _pages[_index]),
              ],
            );
          }

          // 2. จอแคบ (< 700): แสดงเฉพาะเนื้อหา (แถบ BottomNavigationBar จะอยู่นอก LayoutBuilder)
          return _pages[_index];
        },
      ),
      // แถบล่างแสดงเฉพาะเมื่อจอกว้างน้อยกว่า 700px
      bottomNavigationBar: MediaQuery.of(context).size.width < 700
          ? BottomNavigationBar(
              currentIndex: _index,
              onTap: (i) => setState(() => _index = i),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'แรก',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: 'ฉัน',
                ),
              ],
            )
          : null,
    );
  }
}