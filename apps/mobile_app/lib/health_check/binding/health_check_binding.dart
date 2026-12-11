import 'package:get/get.dart';

import '../controller/health_check_controller.dart';

class HealthCheckBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HealthCheckController>(HealthCheckController.new);
  }
}
