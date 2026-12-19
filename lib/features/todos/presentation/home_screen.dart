import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme_provider.dart';
import 'todos_providers.dart';
import 'widgets/todo_tile.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final todos = ref.watch(todosProvider);
    final filter = ref.watch(filterProvider);
    final done = todos.where((t) => t.isCompleted).length;
    final visible = todos
        .where((t) => switch (filter) {
              TodoFilter.all => true,
              TodoFilter.active => !t.isCompleted,
              TodoFilter.done => t.isCompleted,
            })
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My To-Dos'),
        actions: [
          IconButton(
            tooltip: 'Switch theme',
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) => RotationTransition(
                turns: animation,
                child: FadeTransition(opacity: animation, child: child),
              ),
              child: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                key: ValueKey(isDark),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          Card(
            color: scheme.primary,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$done of ${todos.length} tasks done',
                    style: TextStyle(
                      color: scheme.onPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TweenAnimationBuilder<double>(
                    tween: Tween(
                      end: todos.isEmpty ? 0 : done / todos.length,
                    ),
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOut,
                    builder: (context, value, _) => LinearProgressIndicator(
                      value: value,
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(8),
                      color: scheme.onPrimary,
                      backgroundColor: scheme.onPrimary.withValues(alpha: 0.25),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              for (final option in TodoFilter.values)
                ChoiceChip(
                  label: Text(switch (option) {
                    TodoFilter.all => 'All',
                    TodoFilter.active => 'Active',
                    TodoFilter.done => 'Done',
                  }),
                  selected: filter == option,
                  showCheckmark: false,
                  selectedColor: scheme.primary,
                  backgroundColor: scheme.surface,
                  labelStyle: TextStyle(
                    color: filter == option ? scheme.onPrimary : scheme.onSurface,
                  ),
                  onSelected: (_) =>
                      ref.read(filterProvider.notifier).select(option),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (visible.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 64),
              child: Column(
                children: [
                  Icon(Icons.local_florist, size: 72, color: scheme.onSurface),
                  const SizedBox(height: 12),
                  Text(
                    todos.isEmpty ? 'No todos yet' : 'Nothing here',
                    style: TextStyle(fontSize: 18, color: scheme.onSurface),
                  ),
                  if (todos.isEmpty) ...[
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => context.push('/todo/new'),
                      child: const Text('Add your first todo'),
                    ),
                  ],
                ],
              ),
            ),
          for (final todo in visible)
            Padding(
              key: ValueKey(todo.id),
              padding: const EdgeInsets.only(bottom: 10),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOutCubic,
                builder: (context, t, child) => Opacity(
                  opacity: t,
                  child: Transform.translate(
                    offset: Offset(0, 24 * (1 - t)),
                    child: child,
                  ),
                ),
                child: TodoTile(todo: todo),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/todo/new'),
        icon: const Icon(Icons.add),
        label: const Text('Add task'),
      ),
    );
  }
}
