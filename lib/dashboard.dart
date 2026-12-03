import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/configs/colors.dart';
import 'package:my_app/controllers/homecontroller.dart';
import 'package:my_app/controllers/logincontroller.dart';
import 'package:my_app/controllers/watchescontroller.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final Homecontroller homeController = Get.find<Homecontroller>();
    final Logincontroller loginController = Get.put(Logincontroller());
    final WatchesController watchesController = Get.find<WatchesController>();

    return Scaffold(
      backgroundColor: surfaceIvory,
      appBar: AppBar(
        title: const Text(
          'AURELIA HOROLOGY',
          style: TextStyle(
            letterSpacing: 2.0,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
        backgroundColor: primarycolor,
        foregroundColor: accentGold,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, size: 20),
            tooltip: 'Sign Out',
            onPressed: () => Get.offAllNamed('/login'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              final user = loginController.username.value.isEmpty
                  ? 'Concierge'
                  : loginController.username.value;
              return Text(
                'Welcome, $user',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: primarycolor,
                ),
              );
            }),
            const SizedBox(height: 4),
            Text(
              'Private Salon & Vault Overview',
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: [
                Obx(
                  () => _buildStatCard(
                    title: 'Boutique Sales',
                    value: watchesController.formattedBoutiqueSales,
                    icon: Icons.account_balance_wallet_outlined,
                  ),
                ),
                Obx(
                  () => _buildStatCard(
                    title: 'Pieces Sold',
                    value: '${watchesController.piecesSold}',
                    icon: Icons.watch,
                  ),
                ),
                Obx(
                  () => GestureDetector(
                    onTap: () {
                      if (watchesController.isVaultEmpty) {
                        watchesController.showVaultEmptyBanner();
                      }
                    },
                    child: _buildStatCard(
                      title: 'Vault Stock',
                      value: '${watchesController.vaultStock}',
                      icon: Icons.lock_outline,
                    ),
                  ),
                ),
                Obx(
                  () => _buildStatCard(
                    title: 'VIP Reservations',
                    value: '${watchesController.acquisitions.length}',
                    icon: Icons.verified_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'SALON SHORTCUTS',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: primarycolor,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => homeController.setselected(1),
                    icon: const Icon(Icons.watch_outlined, size: 18),
                    label: const Text('Timepiece Vault'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primarycolor,
                      foregroundColor: accentGold,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => homeController.setselected(2),
                    icon: const Icon(Icons.receipt_long_outlined, size: 18),
                    label: const Text('Acquisitions'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentGold,
                      foregroundColor: primarycolor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'RECENT ACQUISITIONS',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: primarycolor,
              ),
            ),
            const SizedBox(height: 10),
            Obx(() {
              final recentItems =
                  watchesController.acquisitions.take(3).toList();
              return Column(
                children: recentItems.map((order) {
                  final refId = (order['id'] ?? '').toString();
                  final watchModel =
                      (order['watch'] ?? order['name'] ?? 'Timepiece')
                          .toString();
                  final price = (order['price'] ?? '').toString();
                  final status = (order['status'] ?? 'Reserved').toString();
                  final imagePath =
                      (order['image'] ?? 'assets/images/ap_royal_oak.jpg')
                          .toString();

                  return _buildOrderTile(
                    refId,
                    watchModel,
                    price,
                    status,
                    imagePath,
                  );
                }).toList(),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: accentGold.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: primarycolor,
            child: Icon(icon, color: accentGold, size: 18),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: primarycolor,
                ),
              ),
              Text(
                title,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderTile(
    String refId,
    String watchModel,
    String price,
    String status,
    String imagePath,
  ) {
    final isDelivered = status == 'Delivered';
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            imagePath,
            width: 48,
            height: 48,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const SizedBox(
              width: 48,
              height: 48,
              child: Icon(Icons.watch),
            ),
          ),
        ),
        title: Text(
          watchModel,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        subtitle: Text('$refId • $price', style: const TextStyle(fontSize: 12)),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: isDelivered
                ? primarycolor
                : accentGold.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: isDelivered ? accentGold : primarycolor,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
        ),
      ),
    );
  }
}