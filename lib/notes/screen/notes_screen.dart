import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/notes_controller.dart';
import '../model/note_model.dart';

class NotesScreen extends GetView<NotesController> {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Notes'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh),
            onPressed: controller.fetchNotes,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.notes.isEmpty) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.sticky_note_2_outlined, size: 64, color: Colors.grey),
                SizedBox(height: 12),
                Text('No notes yet', style: TextStyle(color: Colors.grey)),
                SizedBox(height: 4),
                Text(
                  'Tap + to add your first note',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: controller.fetchNotes,
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: controller.notes.length,
            itemBuilder: (context, index) {
              final note = controller.notes[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ListTile(
                  leading: Checkbox(
                    value: note.isDone,
                    onChanged: (_) => controller.toggleDone(note),
                  ),
                  title: Text(
                    note.title,
                    style: TextStyle(
                      decoration:
                          note.isDone ? TextDecoration.lineThrough : null,
                      color: note.isDone ? Colors.grey : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => _confirmDelete(note),
                  ),
                ),
              );
            },
          ),
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add Note'),
      ),
    );
  }

  Future<void> _showAddDialog() async {
    final textController = TextEditingController();
    final result = await Get.dialog<String>(
      AlertDialog(
        title: const Text('New Note'),
        content: TextField(
          controller: textController,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            hintText: 'Enter note title',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (value) => Get.back(result: value),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Get.back(result: textController.text),
            child: const Text('Add'),
          ),
        ],
      ),
    );

    if (result != null && result.trim().isNotEmpty) {
      await controller.addNote(result);
    }
  }

  Future<void> _confirmDelete(Note note) async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Delete note?'),
        content: Text('"${note.title}" will be removed.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Get.back(result: true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await controller.deleteNote(note);
    }
  }
}
