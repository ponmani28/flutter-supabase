import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:monorepo_ui/ui.dart';

import '../controller/health_check_controller.dart';

class HealthCheckView extends GetView<HealthCheckController> {
  const HealthCheckView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PROJ-101 Health Check')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final result = controller.healthCheck.value;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            StatusCard(
              title: 'Monorepo Status',
              status: 'ready',
              message: 'Flutter app, core, models, and UI packages are linked.',
            ),
            const SizedBox(height: 8),
            const StatusCard(
              title: 'Package Links',
              status: 'connected',
              message:
                  'apps/mobile_app -> packages/core, packages/models, packages/ui',
            ),
            const SizedBox(height: 8),
            StatusCard(
              title: 'Supabase Ping',
              status: result?.status ?? 'unknown',
              message: result?.message ?? 'No health check result.',
            ),
            const SizedBox(height: 16),
            Text(
              controller.isConfigured.value
                  ? 'Supabase environment is configured.'
                  : 'Supabase environment is not configured; showing mock data.',
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: controller.runHealthCheck,
              icon: const Icon(Icons.refresh),
              label: const Text('Run Ping Again'),
            ),
          ],
        );
      }),
    );
  }
}
