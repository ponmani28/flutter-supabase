import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_routes.dart';
import '../controller/home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: controller.signOut,
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, size: 72, color: Color(0xFF3ECF8E)),
            const SizedBox(height: 16),
            const Text(
              'You are signed in',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(controller.email, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => Get.toNamed(Routes.notes),
              icon: const Icon(Icons.sticky_note_2_outlined),
              label: const Text('My Notes'),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () => Get.toNamed(Routes.profile),
              icon: const Icon(Icons.person_outline),
              label: const Text('My Profile'),
            ),
            const SizedBox(height: 12),
            Obx(
              () => FilledButton.icon(
                onPressed: controller.isLoading.value ? null : controller.signOut,
                icon: const Icon(Icons.logout),
                label: const Text('Sign Out'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
