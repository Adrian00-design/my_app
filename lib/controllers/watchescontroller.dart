import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class WatchesController extends GetxController {
  final watches = <dynamic>[].obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;

  final acquisitions = <dynamic>[].obs;

  // Hardcoded starting vault stock count before reservations/deliveries
  static const int baseVaultStock = 50;

  int get piecesSold => acquisitions
      .where(
        (item) =>
            (item['status'] ?? '').toString().trim().toLowerCase() ==
            'delivered',
      )
      .length;

  int get vaultStock {
    final reservedOrDelivered = acquisitions.where((item) {
      final status = (item['status'] ?? '').toString().trim().toLowerCase();
      return status == 'reserved' || status == 'delivered';
    }).length;
    final remaining = baseVaultStock - reservedOrDelivered;
    return remaining < 0 ? 0 : remaining;
  }

  bool get isVaultEmpty => vaultStock <= 0;

  void showVaultEmptyBanner() {
    Get.snackbar(
      'Vault Stock Empty',
      'No watches available in the vault. You can still reserve, store, or deliver existing orders.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFF1A1A1A),
      colorText: const Color(0xFFD4AF37),
      margin: const EdgeInsets.all(12),
    );
  }

  Future<void> storeWatchInVault(Map<String, dynamic> watch) async {
    watches.add(Map<String, dynamic>.from(watch));
    watches.refresh();
  }

  double _parsePrice(dynamic rawPrice) {
    if (rawPrice == null) return 0;
    final cleaned = rawPrice.toString().replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0;
  }

  double get boutiqueSales => acquisitions
      .where(
        (item) =>
            (item['status'] ?? '').toString().trim().toLowerCase() ==
            'delivered',
      )
      .fold(0.0, (sum, item) => sum + _parsePrice(item['price']));

  String get formattedBoutiqueSales {
    final total = boutiqueSales;
    if (total >= 1000000) {
      return 'KES ${(total / 1000000).toStringAsFixed(2)}M';
    }
    final whole = total.round().toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
    return 'KES $whole';
  }

  @override
  void onInit() {
    super.onInit();
    getWatches();
    getOrders();
  }

  Future<void> getWatches() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final url = Uri.parse("http://localhost/aurelia_api/getwatches.php");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final watchesData =
            decoded is Map<String, dynamic> ? decoded['data'] : null;

        if (watchesData is List) {
          watches.assignAll(watchesData);
        } else {
          errorMessage.value = "Unexpected response format";
        }
      } else {
        errorMessage.value = "Failed to load watches (${response.statusCode})";
      }
    } catch (e) {
      errorMessage.value = "Error loading watches: $e";
    } finally {
      isLoading.value = false;
      debugPrint("done");
    }
  }

  Future<void> getOrders() async {
    try {
      final url = Uri.parse("http://localhost/aurelia_api/get_order.php");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final ordersData =
            decoded is Map<String, dynamic> ? decoded['data'] : null;

        if (ordersData is List) {
          acquisitions.assignAll(
            ordersData
                .whereType()
                .map((item) => Map<String, dynamic>.from(item))
                .toList(),
          );
        }
      }
    } catch (e) {
      debugPrint("Error loading orders: $e");
    }
  }

  Future<void> reserveWatch(Map<String, dynamic> watch) async {
    final nextCode = '#AUR-${810 + acquisitions.length}';
    final watchName =
        (watch['name'] ?? watch['model'] ?? 'Timepiece').toString();
    final brand = (watch['brand'] ?? '').toString();
    final rawPrice = watch['price']?.toString() ?? '0';
    final formattedPrice =
        rawPrice.startsWith('KES') ? rawPrice : 'KES $rawPrice';

    final newAcquisition = <String, dynamic>{
      'id': nextCode,
      'name': watchName,
      'brand': brand,
      'client': 'VIP Client',
      'serial':
          '#RES-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
      'price': formattedPrice,
      'status': 'Reserved',
      'image': (watch['image'] ?? 'assets/images/ap_royal_oak.jpg').toString(),
    };

    acquisitions.insert(0, newAcquisition);

    try {
      final response = await http.post(
        Uri.parse("http://localhost/aurelia_api/reserve_watch.php"),
        body: {
          'ref_id': newAcquisition['id'].toString(),
          'watch_model': newAcquisition['name'].toString(),
          'price': newAcquisition['price'].toString(),
          'status': newAcquisition['status'].toString(),
        },
      );
      debugPrint("Reserve response (${response.statusCode}): ${response.body}");
    } catch (e) {
      debugPrint("Backend reserve sync skipped/failed: $e");
    }
  }

  Future<void> updateOrderStatus(String refId, String newStatus) async {
    final index = acquisitions.indexWhere((item) => item['id'] == refId);
    if (index != -1) {
      final updated = Map<String, dynamic>.from(acquisitions[index]);
      updated['status'] = newStatus;
      acquisitions[index] = updated;
      acquisitions.refresh();
    }

    try {
      final response = await http.post(
        Uri.parse("http://localhost/aurelia_api/update_order_status.php"),
        body: {
          'ref_id': refId,
          'status': newStatus,
        },
      );
      debugPrint(
        "Status update response (${response.statusCode}): ${response.body}",
      );
    } catch (e) {
      debugPrint("Error updating order status: $e");
    }
  }
}