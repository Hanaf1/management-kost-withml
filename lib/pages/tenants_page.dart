import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TenantsPage extends StatelessWidget {
  final List<Map<String, dynamic>> tenants = [
    {'name': 'Budi Santoso', 'room': 'A-01', 'phone': '081234567890', 'status': 'Lunas'},
    {'name': 'Siti Aminah', 'room': 'A-02', 'phone': '081298765432', 'status': 'Belum Bayar'},
    {'name': 'Ahmad Fauzi', 'room': 'A-04', 'phone': '081356789012', 'status': 'Lunas'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Data Penghuni'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.person_add),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Fitur tambah penghuni')),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: tenants.length,
        itemBuilder: (context, index) {
          final tenant = tenants[index];
          return Card(
            margin: EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue.shade100,
                child: Text(
                  tenant['name'][0],
                  style: TextStyle(
                    color: Colors.blue.shade800,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                tenant['name'],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kamar: ${tenant['room']}'),
                  Text('HP: ${tenant['phone']}'),
                  Container(
                    margin: EdgeInsets.only(top: 4),
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: tenant['status'] == 'Lunas'
                          ? Colors.green.shade100
                          : Colors.red.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      tenant['status'],
                      style: TextStyle(
                        color: tenant['status'] == 'Lunas'
                            ? Colors.green.shade800
                            : Colors.red.shade800,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              trailing: IconButton(
                icon: Icon(Icons.phone, color: Colors.green),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Menelepon ${tenant['name']}')),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

