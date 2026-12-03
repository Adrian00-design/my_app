import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/controllers/watchescontroller.dart';

class WatchesScreen extends StatelessWidget {
  const WatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final WatchesController watchesController = Get.find<WatchesController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Timepiece Vault')),
      body: Obx(() {
        if (watchesController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (watchesController.errorMessage.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(watchesController.errorMessage.value),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: watchesController.getWatches,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: watchesController.watches.length,
          itemBuilder: (context, index) {
            final rawWatch = watchesController.watches[index];
            final watch = rawWatch is Map<String, dynamic>
                ? rawWatch
                : (rawWatch is Map
                    ? Map<String, dynamic>.from(rawWatch)
                    : <String, dynamic>{'name': rawWatch.toString()});

            final brand = (watch['brand'] ?? '').toString();
            final name = (watch['name'] ?? watch['model'] ?? 'Timepiece').toString();
            final price = (watch['price'] ?? 'Ksh 1,200,000').toString();

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Image.network(
                      'https://via.placeholder.com/80',
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const SizedBox(
                        width: 80,
                        height: 80,
                        child: Icon(Icons.watch),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(brand),
                          Text(
                            name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(price),
                          const Text("Buss Down VVS Diamonds"),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        await watchesController.reserveWatch(watch);
                        Get.snackbar(
                          'Private Viewing Requested',
                          '$brand $name reserved in your salon.',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                      child: const Text('Reserve'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}