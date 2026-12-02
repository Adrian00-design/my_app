import 'package:flutter/material.dart';
import 'package:my_app/configs/colors.dart';

class Orders extends StatelessWidget {
  const Orders({super.key});

  final List acquisitions = const [
    {
      'id': '#AUR-809',
      'watch': 'Royal Oak Chronograph 41mm',
      'client': 'Daniel K. • Serial #AP-99214',
      'price': 'KES 1,450,000',
      'status': 'Delivered',
    },
    {
      'id': '#AUR-808',
      'watch': 'Submariner Date Oystersteel',
      'client': 'Sophia M. • Serial #RLX-44108',
      'price': 'KES 1,120,000',
      'status': 'Swiss Certified',
    },
    {
      'id': '#AUR-807',
      'watch': 'Nautilus Moonphase Rose Gold',
      'client': 'Victor N. • Serial #PP-77310',
      'price': 'KES 2,280,000',
      'status': 'Delivered',
    },
    {
      'id': '#AUR-806',
      'watch': 'Speedmaster Moonwatch',
      'client': 'Amara O. • Serial #OMG-12094',
      'price': 'KES 920,000',
      'status': 'In Vault',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surfaceIvory,
      appBar: AppBar(
        title: const Text(
          'ACQUISITIONS',
          style: TextStyle(letterSpacing: 1.8, fontSize: 16),
        ),
        centerTitle: true,
        backgroundColor: primarycolor,
        foregroundColor: accentGold,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: acquisitions.length,
        itemBuilder: (context, index) {
          final order = acquisitions[index];
          return Card(
            color: Colors.white,
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: const CircleAvatar(
                backgroundColor: primarycolor,
                child: Icon(Icons.verified_user, color: accentGold, size: 20),
              ),
              title: Text(
                order['watch']!,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '${order['id']} • ${order['client']}\n${order['price']}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                ),
              ),
              trailing: Chip(
                label: Text(
                  order['status']!,
                  style: const TextStyle(
                    color: accentGold,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: primarycolor,
              ),
            ),
          );
        },
      ),
    );
  }
}