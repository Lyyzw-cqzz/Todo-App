import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models.dart';
import 'todos_providers.dart';

void deleteWithUndo(BuildContext context, WidgetRef ref, Todo todo) {
  final notifier = ref.read(todosProvider.notifier);
  final index = ref.read(todosProvider).indexWhere((t) => t.id == todo.id);
  final messenger = ScaffoldMessenger.of(context);
  notifier.remove(todo.id);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      content: const Text('Todo deleted'),
      persist: false,
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () => notifier.restore(todo, index),
      ),
    ),
  );
}
