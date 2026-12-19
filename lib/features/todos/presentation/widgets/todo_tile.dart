import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme.dart';
import '../../../../domain/models.dart';
import '../delete_with_undo.dart';
import '../format_date.dart';
import '../todos_providers.dart';

class TodoTile extends ConsumerWidget {
  const TodoTile({super.key, required this.todo});

  final Todo todo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final base = Theme.of(context).textTheme.titleMedium!;
    final due = todo.dueDate;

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
      onDismissed: (_) => deleteWithUndo(context, ref, todo),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          leading: Checkbox(
            value: todo.isCompleted,
            onChanged: (_) => ref.read(todosProvider.notifier).toggle(todo.id),
          ),
          title: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 250),
            style: base.copyWith(
              color: todo.isCompleted ? AppColors.taupe : scheme.onSurface,
              decoration: todo.isCompleted
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
            ),
            child: Text(todo.title),
          ),
          subtitle: (todo.note.isEmpty && due == null)
              ? null
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (todo.note.isNotEmpty)
                      Text(
                        todo.note,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    if (due != null)
                      Row(
                        children: [
                          const Icon(Icons.event, size: 14),
                          const SizedBox(width: 4),
                          Text('Due ${formatDate(due)}'),
                        ],
                      ),
                  ],
                ),
          trailing: IconButton(
            tooltip: 'Delete',
            icon: const Icon(Icons.delete_outline),
            onPressed: () => deleteWithUndo(context, ref, todo),
          ),
          onTap: () => context.push('/todo/${todo.id}'),
        ),
      ),
    );
  }
}
