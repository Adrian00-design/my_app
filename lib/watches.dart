import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/controllers/watchescontroller.dart';

WatchesController watchesController = Get.put(WatchesController());

class WatchesScreen extends StatelessWidget {
  const WatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => watchesController.isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: watchesController.watches.length,
              itemBuilder: (context, index) {
                return Row(
                  children: [
                    Image.network('https://via.placeholder.com/80'),
                    Column(
                      children: [
                        Text('${watchesController.watches[index]['brand'] ?? ''}'),
                        const Text("Ksh 1,200,000"),
                        const Text("Buss Down VVS Diamonds"),
                      ],
                    ),
                  ],
                );
              },
            )),
    );
  }
}