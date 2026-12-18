import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme.dart';
import '../../../../domain/models.dart';
import '../todos_providers.dart';

class TodoTile extends ConsumerWidget {
  const TodoTile({super.key, required this.todo});

  final Todo todo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final base = Theme.of(context).textTheme.titleMedium!;

    return Dismissible(
      key: ValueKey('dismiss-${todo.id}'),
      direction: DismissDirection.endToStart,
      background: Align(
        alignment: Alignment.centerRight,
        child: Padding(
          padding: const EdgeInsets.only(right: 24),
          child: Icon(Icons.delete, color: scheme.onSurface),
        ),
      ),
      onDismissed: (_) {
        final notifier = ref.read(todosProvider.notifier);
        final index =
            ref.read(todosProvider).indexWhere((t) => t.id == todo.id);
        notifier.remove(todo.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Task deleted'),
            persist: false,
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () => notifier.restore(todo, index),
            ),
          ),
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          leading: Checkbox(
            value: todo.isCompleted,
            onChanged: (_) => ref.read(todosProvider.notifier).toggle(todo.id),
          ),
          title: Hero(
            tag: 'todo-title-${todo.id}',
            child: Material(
              type: MaterialType.transparency,
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                style: base.copyWith(
                  color: todo.isCompleted ? AppColors.taupe : scheme.onSurface,
                  decoration: todo.isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
                child: Text(todo.title),
              ),
            ),
          ),
          subtitle: todo.description.isEmpty
              ? null
              : Text(
                  todo.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/todos/${todo.id}'),
        ),
      ),
    );
  }
}
