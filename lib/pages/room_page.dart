import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RoomsPage extends StatelessWidget {
  final List<Map<String, dynamic>> rooms = [
    {'number': 'A-01', 'tenant': 'Budi Santoso', 'price': '3.000.000', 'status': 'Terisi', 'payment': 'Lunas'},
    {'number': 'A-02', 'tenant': 'Siti Aminah', 'price': '2.800.000', 'status': 'Terisi', 'payment': 'Belum Bayar'},
    {'number': 'A-03', 'tenant': null, 'price': '3.200.000', 'status': 'Kosong', 'payment': null},
    {'number': 'A-04', 'tenant': 'Ahmad Fauzi', 'price': '3.000.000', 'status': 'Terisi', 'payment': 'Lunas'},
    {'number': 'A-05', 'tenant': null, 'price': '2.900.000', 'status': 'Kosong', 'payment': null},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Data Kamar'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Fitur tambah kamar')),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: rooms.length,
        itemBuilder: (context, index) {
          final room = rooms[index];
          return Card(
            margin: EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: room['status'] == 'Terisi'
                      ? Colors.green.shade100
                      : Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  room['status'] == 'Terisi' ? Icons.hotel : Icons.hotel_outlined,
                  color: room['status'] == 'Terisi' ? Colors.green : Colors.orange,
                ),
              ),
              title: Text(
                'Kamar ${room['number']}',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(room['tenant'] ?? 'Kamar Kosong'),
                  Text('Rp ${room['price']}'),
                  if (room['payment'] != null)
                    Container(
                      margin: EdgeInsets.only(top: 4),
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: room['payment'] == 'Lunas'
                            ? Colors.green.shade100
                            : Colors.red.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        room['payment'],
                        style: TextStyle(
                          color: room['payment'] == 'Lunas'
                              ? Colors.green.shade800
                              : Colors.red.shade800,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),
              trailing: Icon(Icons.more_vert),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Detail kamar ${room['number']}')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}