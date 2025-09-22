import 'package:flutter/material.dart';
import 'package:managementkost/pages/dashboard_page.dart';
import 'package:managementkost/pages/payments_page.dart';
import 'package:managementkost/pages/room_page.dart';
import 'package:managementkost/pages/tenants_page.dart';

void main() {
  runApp(KostApp());
}

class KostApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kost Management',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final List<Widget> pages = [
    DashboardPage(),
    RoomsPage(),
    TenantsPage(),
    PaymentsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.hotel),
            label: 'Kamar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Penghuni',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.payment),
            label: 'Pembayaran',
          ),
        ],
      ),
    );
  }
}