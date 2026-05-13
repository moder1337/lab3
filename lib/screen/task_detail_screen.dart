import 'package:flutter/material.dart';

class TaskDetailScreen extends StatelessWidget {
  final String taskTitle;
  final int taskIndex;
  final Function(int) onDelete;

  const TaskDetailScreen({
    super.key,
    required this.taskTitle,
    required this.taskIndex,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Деталі завдання'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Підтвердження'),
                  content: const Text('Видалити це завдання?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Скасувати'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pop(context);
                        onDelete(taskIndex);
                      },
                      style: TextButton.styleFrom(foregroundColor: Colors.red),
                      child: const Text('Видалити'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Назва:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              taskTitle,
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 24),
            const Text(
              'Опис:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Опис завдання буде тут...'),
          ],
        ),
      ),
    );
  }
}
