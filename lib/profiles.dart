import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/configs/colors.dart';
import 'package:my_app/controllers/homecontroller.dart';
import 'package:my_app/controllers/logincontroller.dart';
import 'package:my_app/controllers/watchescontroller.dart';

class Profiles extends StatelessWidget {
  const Profiles({super.key});

  @override
  Widget build(BuildContext context) {
    final Homecontroller homeController = Get.find<Homecontroller>();
    final Logincontroller loginController = Get.put(Logincontroller());
    final WatchesController watchesController = Get.find<WatchesController>();

    return Scaffold(
      backgroundColor: surfaceIvory,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 20),
          tooltip: 'Back to Dashboard',
          onPressed: () => homeController.setselected(0),
        ),
        title: const Text(
          'BOUTIQUE PROFILE',
          style: TextStyle(letterSpacing: 1.8, fontSize: 16),
        ),
        centerTitle: true,
        backgroundColor: primarycolor,
        foregroundColor: accentGold,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 44,
              backgroundColor: primarycolor,
              child: Icon(Icons.diamond, size: 40, color: accentGold),
            ),
            const SizedBox(height: 14),
            Obx(() {
              final name = loginController.username.value.isEmpty
                  ? 'Master Horologist'
                  : loginController.username.value;
              return Text(
                name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primarycolor,
                ),
              );
            }),
            const SizedBox(height: 4),
            const Text(
              'AURELIA GENEVA • NAIROBI SALON',
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 1.4,
                color: accentGold,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 28),
            _buildProfileOption(
              Icons.verified_outlined,
              'Swiss Authenticity Registry',
              onTap: () => _showSalonSheet(
                context: context,
                icon: Icons.verified_outlined,
                title: 'Swiss Authenticity Registry',
                subtitle: 'GENEVA HALLMARK & PROVENANCE LEDGER',
                lines: [
                  'Verified Timepieces in Vault: ${watchesController.vaultStock}',
                  'Recorded Salon Acquisitions: ${watchesController.acquisitions.length}',
                  'Each reference includes serialized movement certification and Geneva origin seal.',
                ],
              ),
            ),
            _buildProfileOption(
              Icons.build_circle_outlined,
              'Watchmaker Service & Calibration',
              onTap: () => _showSalonSheet(
                context: context,
                icon: Icons.build_circle_outlined,
                title: 'Watchmaker Service & Calibration',
                subtitle: 'NAIROBI PRIVATE ATELIER',
                lines: [
                  'Atelier Hours: Mon–Sat, 09:00 – 18:00 EST',
                  'Complimentary case cleaning, amplitude timing check, and pressure testing.',
                  'Recommended mechanical caliber overhaul interval: every 5 years.',
                ],
              ),
            ),
            _buildProfileOption(
              Icons.security_outlined,
              'Vault Insurance & Appraisal',
              onTap: () => _showSalonSheet(
                context: context,
                icon: Icons.security_outlined,
                title: 'Vault Insurance & Appraisal',
                subtitle: 'SPECIE & PRIVATE VAULT COVERAGE',
                lines: [
                  'Boutique Sales Volume Tracked: ${watchesController.formattedBoutiqueSales}',
                  'All reserved salon pieces carry full transit and biometric vault protection.',
                  'Annual market valuation certificates issued upon client delivery.',
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  loginController.username.value = '';
                  Get.offAllNamed('/login');
                },
                icon: const Icon(Icons.logout),
                label: const Text('LOCK VAULT & SIGN OUT'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primarycolor,
                  foregroundColor: accentGold,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(
    IconData icon,
    String title, {
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        leading: Icon(icon, color: primarycolor),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.chevron_right, color: accentGold),
      ),
    );
  }

  void _showSalonSheet({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required List<String> lines,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: surfaceIvory,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: primarycolor,
                  child: Icon(icon, color: accentGold, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: primarycolor,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.2,
                          color: accentGold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            ...lines.map(
              (text) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 6),
                      child: Icon(Icons.circle, size: 6, color: accentGold),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        text,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.4,
                          color: Colors.grey[800],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primarycolor,
                  foregroundColor: accentGold,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('CLOSE'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}