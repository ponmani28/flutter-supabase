import 'dart:async';

import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/app_logger.dart';
import '../../routes/app_routes.dart';
import '../model/note_model.dart';

class NotesController extends GetxController {
  final SupabaseClient _client = Supabase.instance.client;
  StreamSubscription<List<Map<String, dynamic>>>? _subscription;

  final notes = <Note>[].obs;
  final isLoading = true.obs;
  final isSaving = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotes();
    _subscribeRealtime();
  }

  /// Guaranteed load of the current user's notes via REST.
  Future<void> fetchNotes() async {
    if (_client.auth.currentUser == null) {
      Get.offAllNamed(Routes.login);
      return;
    }

    try {
      isLoading.value = true;
      final data = await _client
          .from('notes')
          .select()
          .order('created_at', ascending: false);

      notes.value = data.map((e) => Note.fromMap(e)).toList();
    } on PostgrestException catch (e, st) {
      AppLogger.error('NotesController.fetchNotes (PostgrestException)', e, st);
      Get.snackbar(
        'Error',
        e.message,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e, st) {
      AppLogger.error('NotesController.fetchNotes', e, st);
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Live updates from Supabase Realtime. Optional: if realtime fails, the
  /// REST fetch above still works and mutations refetch below.
  void _subscribeRealtime() {
    _subscription?.cancel();
    _subscription = _client
        .from('notes')
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false)
        .listen(
      (data) {
        notes.value = data.map((e) => Note.fromMap(e)).toList();
        isLoading.value = false;
      },
      onError: (error, stackTrace) {
        AppLogger.error('NotesController realtime stream', error, stackTrace);
      },
    );
  }

  Future<void> addNote(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    if (_client.auth.currentUser == null) {
      Get.offAllNamed(Routes.login);
      return;
    }

    try {
      isSaving.value = true;
      await _client.from('notes').insert({'title': trimmed});
      await fetchNotes();
    } on PostgrestException catch (e, st) {
      AppLogger.error('NotesController.addNote (PostgrestException)', e, st);
      Get.snackbar(
        'Error',
        e.message,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e, st) {
      AppLogger.error('NotesController.addNote', e, st);
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isSaving.value = false;
    }
  }

  Future<void> toggleDone(Note note) async {
    if (_client.auth.currentUser == null) {
      Get.offAllNamed(Routes.login);
      return;
    }

    try {
      await _client
          .from('notes')
          .update({'is_done': !note.isDone}).eq('id', note.id);
      await fetchNotes();
    } catch (e, st) {
      AppLogger.error('NotesController.toggleDone', e, st);
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> deleteNote(Note note) async {
    if (_client.auth.currentUser == null) {
      Get.offAllNamed(Routes.login);
      return;
    }

    try {
      await _client.from('notes').delete().eq('id', note.id);
      await fetchNotes();
    } catch (e, st) {
      AppLogger.error('NotesController.deleteNote', e, st);
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
