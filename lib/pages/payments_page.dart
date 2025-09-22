// Payments Page
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PaymentsPage extends StatelessWidget {
  final List<Map<String, dynamic>> payments = [
    {
      'tenant': 'Budi Santoso',
      'room': 'A-01',
      'amount': '3.000.000',
      'date': '1 Sep 2024',
      'status': 'Lunas'
    },
    {
      'tenant': 'Ahmad Fauzi',
      'room': 'A-04',
      'amount': '3.000.000',
      'date': '3 Sep 2024',
      'status': 'Lunas'
    },
    {
      'tenant': 'Siti Aminah',
      'room': 'A-02',
      'amount': '2.800.000',
      'date': 'Jatuh tempo: 5 Sep',
      'status': 'Belum Bayar'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pembayaran'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.add_card),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Catat pembayaran baru')),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: payments.length,
        itemBuilder: (context, index) {
          final payment = payments[index];
          return Card(
            margin: EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: payment['status'] == 'Lunas'
                      ? Colors.green.shade100
                      : Colors.red.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  payment['status'] == 'Lunas' ? Icons.check_circle : Icons
                      .schedule,
                  color: payment['status'] == 'Lunas' ? Colors.green : Colors
                      .red,
                ),
              ),
              title: Text(
                payment['tenant'],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kamar: ${payment['room']}'),
                  Text('Rp ${payment['amount']}'),
                  Text(payment['date']),
                ],
              ),
              trailing: payment['status'] != 'Lunas'
                  ? ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(
                        'Konfirmasi pembayaran ${payment['tenant']}')),
                  );
                },
                child: Text('Bayar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              )
                  : Icon(Icons.check_circle, color: Colors.green),
            ),
          );
        },
      ),
    );
  }
}