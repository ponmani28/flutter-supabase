import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/app_logger.dart';
import '../../routes/app_routes.dart';

class HomeController extends GetxController {
  final isLoading = false.obs;

  String get email =>
      Supabase.instance.client.auth.currentUser?.email ?? 'Unknown user';

  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await Supabase.instance.client.auth.signOut();
      Get.offAllNamed(Routes.login);
    } catch (e, st) {
      AppLogger.error('HomeController.signOut', e, st);
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
