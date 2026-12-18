import '../../../domain/models.dart';
import '../../../domain/todo_repository.dart';

class InMemoryTodoRepository implements TodoRepository {
  List<Todo> _todos = const [];

  @override
  List<Todo> load() => _todos;

  @override
  void save(List<Todo> todos) => _todos = List.unmodifiable(todos);
}
