import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/configs/colors.dart';
import 'package:my_app/controllers/logincontroller.dart';

class Profiles extends StatelessWidget {
  const Profiles({super.key});

  @override
  Widget build(BuildContext context) {
    final Logincontroller loginController = Get.put(Logincontroller());

    return Scaffold(
      backgroundColor: surfaceIvory,
      appBar: AppBar(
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
            _buildProfileOption(Icons.verified_outlined, 'Swiss Authenticity Registry'),
            _buildProfileOption(Icons.build_circle_outlined, 'Watchmaker Service & Calibration'),
            _buildProfileOption(Icons.security_outlined, 'Vault Insurance & Appraisal'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Get.offAllNamed('/login'),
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

  Widget _buildProfileOption(IconData icon, String title) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        leading: Icon(icon, color: primarycolor),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.chevron_right, color: accentGold),
      ),
    );
  }
}