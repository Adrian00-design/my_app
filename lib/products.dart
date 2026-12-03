import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/configs/colors.dart';
import 'package:my_app/controllers/watchescontroller.dart';

class Products extends StatelessWidget {
  const Products({super.key});

  final List<Map<String, String>> watches = const [
    {
      'brand': 'ROLEX',
      'model': 'Cosmograph Daytona',
      'spec': '40mm • 18k Yellow Gold • Automatic',
      'price': 'KES 3,450,000',
      'image': 'assets/images/daytona.jpg',
    },
    {
      'brand': 'PATEK PHILIPPE',
      'model': 'Calatrava Pilot Travel Time',
      'spec': '42mm • White Gold • Caliber 26-330',
      'price': 'KES 4,900,000',
      'image': 'assets/images/patek.jpg',
    },
    {
      'brand': 'AUDEMARS PIGUET',
      'model': 'Royal Oak Selfwinding',
      'spec': '41mm • Stainless Steel • Blue Dial',
      'price': 'KES 3,150,000',
      'image': 'assets/images/ap_royal_oak.jpg',
    },
    {
      'brand': 'OMEGA',
      'model': 'Speedmaster Moonwatch',
      'spec': '42mm • Hesalite Crystal • Manual-Wind',
      'price': 'KES 920,000',
      'image': 'assets/images/moonwatch.jpg',
    },
    {
      'brand': 'CARTIER',
      'model': 'Santos de Cartier Large',
      'spec': '39.8mm • Steel & 18k Gold • Automatic',
      'price': 'KES 1,180,000',
      'image': 'assets/images/cartier_santos.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final WatchesController watchesController = Get.find<WatchesController>();

    return Scaffold(
      backgroundColor: surfaceIvory,
      appBar: AppBar(
        title: const Text(
          'TIMEPIECE VAULT',
          style: TextStyle(letterSpacing: 1.8, fontSize: 16),
        ),
        centerTitle: true,
        backgroundColor: primarycolor,
        foregroundColor: accentGold,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: watches.length,
        itemBuilder: (context, index) {
          final watch = watches[index];
          return Card(
            color: Colors.white,
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: accentGold.withValues(alpha: 0.35)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      watch['image'] ?? 'assets/images/ap_royal_oak.jpg',
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const SizedBox(
                        width: 72,
                        height: 72,
                        child: Icon(Icons.watch),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          watch['brand'] ?? '',
                          style: const TextStyle(
                            color: accentGold,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          watch['model'] ?? 'Timepiece',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: primarycolor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          watch['spec'] ?? '',
                          style:
                              TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              watch['price'] ?? '',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: primarycolor,
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () async {
                                await watchesController.reserveWatch({
                                  'name': watch['model'] ?? 'Timepiece',
                                  'watch': watch['model'] ?? 'Timepiece',
                                  'brand': watch['brand'] ?? '',
                                  'price': watch['price'] ?? '',
                                  'image': watch['image'] ??
                                      'assets/images/ap_royal_oak.jpg',
                                });
                                Get.snackbar(
                                  'Private Viewing Requested',
                                  '${watch['brand'] ?? ''} ${watch['model'] ?? 'Timepiece'} reserved in your salon.',
                                  backgroundColor: primarycolor,
                                  colorText: accentGold,
                                  snackPosition: SnackPosition.BOTTOM,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primarycolor,
                                foregroundColor: accentGold,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 6,
                                ),
                                minimumSize: Size.zero,
                              ),
                              child: const Text(
                                'Reserve',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}