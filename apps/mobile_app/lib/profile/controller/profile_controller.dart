import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/app_logger.dart';
import '../../routes/app_routes.dart';
import '../model/profile_model.dart';

class ProfileController extends GetxController {
  final SupabaseClient _client = Supabase.instance.client;

  final fullNameController = TextEditingController();
  final avatarUrlController = TextEditingController();

  final profile = Rxn<Profile>();
  final isLoading = false.obs;
  final isSaving = false.obs;

  String? get userId => _client.auth.currentUser?.id;
  String get email => _client.auth.currentUser?.email ?? '';

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    final id = userId;
    if (id == null) {
      Get.offAllNamed(Routes.login);
      return;
    }

    try {
      isLoading.value = true;
      final data = await _client
          .from('profiles')
          .select()
          .eq('id', id)
          .maybeSingle();

      if (data != null) {
        final fetched = Profile.fromMap(data);
        profile.value = fetched;
        fullNameController.text = fetched.fullName ?? '';
        avatarUrlController.text = fetched.avatarUrl ?? '';
      }
    } on PostgrestException catch (e, st) {
      AppLogger.error(
          'ProfileController.fetchProfile (PostgrestException)', e, st);
      Get.snackbar(
        'Error',
        e.message,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e, st) {
      AppLogger.error('ProfileController.fetchProfile', e, st);
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> saveProfile() async {
    final id = userId;
    if (id == null) {
      Get.offAllNamed(Routes.login);
      return;
    }

    final avatar = avatarUrlController.text.trim();

    try {
      isSaving.value = true;
      final data = await _client
          .from('profiles')
          .upsert({
            'id': id,
            'full_name': fullNameController.text.trim(),
            'avatar_url': avatar.isEmpty ? null : avatar,
          })
          .select()
          .single();

      profile.value = Profile.fromMap(data);
      Get.snackbar(
        'Saved',
        'Profile updated successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    } on PostgrestException catch (e, st) {
      AppLogger.error(
          'ProfileController.saveProfile (PostgrestException)', e, st);
      Get.snackbar(
        'Error',
        e.message,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e, st) {
      AppLogger.error('ProfileController.saveProfile', e, st);
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isSaving.value = false;
    }
  }

  Future<void> deleteProfile() async {
    final id = userId;
    if (id == null) {
      Get.offAllNamed(Routes.login);
      return;
    }

    try {
      isSaving.value = true;
      await _client.from('profiles').delete().eq('id', id);

      profile.value = null;
      fullNameController.clear();
      avatarUrlController.clear();
      Get.snackbar(
        'Deleted',
        'Profile removed',
        snackPosition: SnackPosition.BOTTOM,
      );
    } on PostgrestException catch (e, st) {
      AppLogger.error(
          'ProfileController.deleteProfile (PostgrestException)', e, st);
      Get.snackbar(
        'Error',
        e.message,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e, st) {
      AppLogger.error('ProfileController.deleteProfile', e, st);
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    fullNameController.dispose();
    avatarUrlController.dispose();
    super.onClose();
  }
}
