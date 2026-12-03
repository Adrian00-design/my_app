import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/configs/colors.dart';
import 'package:my_app/controllers/watchescontroller.dart';

const List<String> _orderStatuses = [
  'Reserved',
  'Swiss Certified',
  'Authenticated',
  'In Vault',
  'Delivered',
];

class Orders extends StatelessWidget {
  const Orders({super.key});

  @override
  Widget build(BuildContext context) {
    final WatchesController watchesController = Get.find<WatchesController>();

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
      body: Obx(() {
        final items = watchesController.acquisitions;

        if (items.isEmpty) {
          return const Center(child: Text('No acquisitions yet.'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final order = items[index];
            final watchTitle =
                (order['watch'] ?? order['name'] ?? 'Timepiece').toString();
            final orderId = (order['id'] ?? '').toString();
            final clientInfo = (order['client'] ?? 'VIP Client').toString();
            final priceText = (order['price'] ?? '').toString();
            final statusText = (order['status'] ?? 'Reserved').toString();
            final List<String> statusOptions = _orderStatuses.contains(statusText)
                ? _orderStatuses
                : [statusText, ..._orderStatuses];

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
                  watchTitle,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    '$orderId • $clientInfo\n$priceText',
                    style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                  ),
                ),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: primarycolor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: DropdownButton<String>(
                    value: statusText,
                    dropdownColor: primarycolor,
                    underline: const SizedBox.shrink(),
                    icon: const Icon(
                      Icons.arrow_drop_down,
                      color: accentGold,
                      size: 18,
                    ),
                    style: const TextStyle(
                      color: accentGold,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                    items: statusOptions
                        .map(
                          (status) => DropdownMenuItem<String>(
                            value: status,
                            child: Text(status),
                          ),
                        )
                        .toList(),
                    onChanged: (newStatus) {
                      if (newStatus != null && newStatus != statusText) {
                        watchesController.updateOrderStatus(orderId, newStatus);
                      }
                    },
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}