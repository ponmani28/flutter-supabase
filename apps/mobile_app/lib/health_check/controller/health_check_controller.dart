import 'package:get/get.dart';
import 'package:monorepo_core/core.dart';
import 'package:monorepo_models/models.dart';

class HealthCheckController extends GetxController {
  HealthCheckController({SupabaseHealthService? healthService})
      : _healthService = healthService ?? const SupabaseHealthService();

  final SupabaseHealthService _healthService;
  final isLoading = true.obs;
  final healthCheck = Rxn<HealthCheckModel>();
  final isConfigured = SupabaseConfig.isConfigured.obs;

  @override
  void onInit() {
    super.onInit();
    runHealthCheck();
  }

  Future<void> runHealthCheck() async {
    isLoading.value = true;
    healthCheck.value = await _healthService.fetchLatest();
    isLoading.value = false;
  }
}
