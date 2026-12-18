import 'models.dart';

abstract interface class TodoRepository {
  List<Todo> load();
  void save(List<Todo> todos);
}
