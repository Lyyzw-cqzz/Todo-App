import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'todos_providers.dart';
import 'widgets/todo_form_sheet.dart';

class TodoDetailScreen extends ConsumerWidget {
  const TodoDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todo = ref.watch(todoProvider(id));
    if (todo == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('To-do not found.')),
      );
    }

    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
        actions: [
          IconButton(
            onPressed: () => TodoFormSheet.show(context, id: id),
            tooltip: 'Edit',
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Hero(
                    tag: 'todo-title-${todo.id}',
                    child: Material(
                      type: MaterialType.transparency,
                      child: Text(todo.title, style: text.headlineSmall),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        todo.isCompleted
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        todo.isCompleted ? 'Completed' : 'Not completed',
                        style: text.labelLarge,
                      ),
                    ],
                  ),
                  const Divider(height: 32),
                  Text(
                    todo.description.isEmpty
                        ? 'No description.'
                        : todo.description,
                    style: text.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
