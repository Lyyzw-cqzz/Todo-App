import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models.dart';
import '../../../domain/todo_repository.dart';
import '../data/in_memory_todo_repository.dart';

final todoRepoProvider = Provider<TodoRepository>(
  (ref) => InMemoryTodoRepository(),
);

final todosProvider = NotifierProvider<TodosNotifier, List<Todo>>(
  TodosNotifier.new,
);

final todoProvider = Provider.family<Todo?, String>(
  (ref, id) => ref.watch(todosProvider).where((t) => t.id == id).firstOrNull,
);

enum TodoFilter { all, active, done }

final filterProvider = NotifierProvider<FilterNotifier, TodoFilter>(
  FilterNotifier.new,
);

class FilterNotifier extends Notifier<TodoFilter> {
  @override
  TodoFilter build() => TodoFilter.all;

  void select(TodoFilter filter) => state = filter;
}

class TodosNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() => ref.watch(todoRepoProvider).load();

  void add(String title, String note, DateTime? dueDate) {
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      note: note,
      dueDate: dueDate,
    );
    _set([todo, ...state]);
  }

  void edit(String id, String title, String note, DateTime? dueDate) => _set([
        for (final t in state)
          t.id == id
              ? t.copyWith(
                  title: title,
                  note: note,
                  dueDate: dueDate,
                  clearDueDate: dueDate == null,
                )
              : t,
      ]);

  void toggle(String id) => _set([
        for (final t in state)
          t.id == id ? t.copyWith(isCompleted: !t.isCompleted) : t,
      ]);

  void remove(String id) => _set([
        for (final t in state)
          if (t.id != id) t,
      ]);

  void restore(Todo todo, int index) =>
      _set([...state]..insert(index.clamp(0, state.length), todo));

  void _set(List<Todo> todos) {
    state = todos;
    ref.read(todoRepoProvider).save(todos);
  }
}
