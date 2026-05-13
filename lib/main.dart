import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do Додаток',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const TaskListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<Map<String, dynamic>> tasks = [
    {
      'title': 'Завершити проєкт',
      'priority': 'Високий',
      'category': 'Робота',
      'completed': false
    },
    {
      'title': 'Купити продукти',
      'priority': 'Середній',
      'category': 'Особисте',
      'completed': false
    },
    {
      'title': 'Вивчити Flutter',
      'priority': 'Високий',
      'category': 'Навчання',
      'completed': false
    },
  ];

  void _addTask(String title) {
    setState(() {
      tasks.add({
        'title': title,
        'priority': 'Середній',
        'category': 'Особисте',
        'completed': false,
      });
    });
  }

  void _toggleCompleted(int index) {
    setState(() {
      tasks[index]['completed'] = !tasks[index]['completed'];
    });
  }

  void _deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мої Завдання'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          final isCompleted = task['completed'];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Checkbox(
                value: isCompleted,
                onChanged: (_) => _toggleCompleted(index),
              ),
              title: Text(
                task['title'],
                style: TextStyle(
                  decoration: isCompleted ? TextDecoration.lineThrough : null,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text('${task['priority']} • ${task['category']}'),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _deleteTask(index),
              ),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(task['title']),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Пріоритет: ${task['priority']}'),
                        const SizedBox(height: 8),
                        Text('Категорія: ${task['category']}'),
                        const SizedBox(height: 8),
                        Text(
                            'Статус: ${isCompleted ? "Виконано" : "Не виконано"}'),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Закрити'),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final controller = TextEditingController();
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Нове завдання'),
              content: TextField(controller: controller, autofocus: true),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Скасувати'),
                ),
                TextButton(
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      _addTask(controller.text);
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Додати'),
                ),
              ],
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
