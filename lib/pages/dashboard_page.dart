import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widgets/activity_item.dart';
import '../widgets/summary_card.dart';

class DashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Summary Cards
            Row(
              children: [
                Expanded(
                  child: SummaryCard(
                    title: 'Total Kamar',
                    value: '20',
                    icon: Icons.hotel,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: SummaryCard(
                    title: 'Terisi',
                    value: '15',
                    icon: Icons.people,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SummaryCard(
                    title: 'Kosong',
                    value: '5',
                    icon: Icons.hotel_outlined,
                    color: Colors.orange,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: SummaryCard(
                    title: 'Pendapatan',
                    value: '45 Jt',
                    icon: Icons.attach_money,
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),

            // Recent Activities
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Aktivitas Terbaru',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 16),

            Expanded(
              child: ListView(
                children: [
                  ActivityItem(
                    title: 'Pembayaran diterima',
                    subtitle: 'Budi Santoso - Kamar A-01',
                    time: '2 jam lalu',
                    icon: Icons.payment,
                  ),
                  ActivityItem(
                    title: 'Penghuni baru',
                    subtitle: 'Siti Aminah - Kamar A-05',
                    time: '1 hari lalu',
                    icon: Icons.person_add,
                  ),
                  ActivityItem(
                    title: 'Kamar dikosongkan',
                    subtitle: 'Ahmad Fauzi - Kamar B-03',
                    time: '3 hari lalu',
                    icon: Icons.exit_to_app,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}