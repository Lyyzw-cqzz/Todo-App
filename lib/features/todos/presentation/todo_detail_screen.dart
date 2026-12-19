import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/models.dart';
import 'delete_with_undo.dart';
import 'format_date.dart';
import 'todos_providers.dart';

class TodoDetailScreen extends ConsumerStatefulWidget {
  const TodoDetailScreen({super.key, this.id});

  final String? id;

  @override
  ConsumerState<TodoDetailScreen> createState() => _TodoDetailScreenState();
}

class _TodoDetailScreenState extends ConsumerState<TodoDetailScreen> {
  final _title = TextEditingController();
  final _note = TextEditingController();
  DateTime? _dueDate;
  Todo? _todo;

  bool get _isNew => widget.id == null;

  @override
  void initState() {
    super.initState();
    final id = widget.id;
    if (id == null) return;
    _todo = ref.read(todoProvider(id));
    _title.text = _todo?.title ?? '';
    _note.text = _todo?.note ?? '';
    _dueDate = _todo?.dueDate;
  }

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _dueDate = picked);
  }

  void _save() {
    final notifier = ref.read(todosProvider.notifier);
    final title = _title.text.trim();
    final note = _note.text.trim();
    final id = widget.id;
    if (id == null) {
      notifier.add(title, note, _dueDate);
    } else {
      notifier.edit(id, title, note, _dueDate);
    }
    context.pop();
  }

  void _delete() {
    deleteWithUndo(context, ref, _todo!);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isNew && _todo == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: const Center(child: Text('Todo not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(_isNew ? 'New todo' : 'Edit todo')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _title,
            autofocus: _isNew,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _note,
            minLines: 3,
            maxLines: 6,
            decoration: const InputDecoration(labelText: 'Note (optional)'),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.event),
                  label: Text(
                    _dueDate == null
                        ? 'Add due date'
                        : 'Due ${formatDate(_dueDate!)}',
                  ),
                ),
              ),
              if (_dueDate != null)
                IconButton(
                  tooltip: 'Clear due date',
                  onPressed: () => setState(() => _dueDate = null),
                  icon: const Icon(Icons.clear),
                ),
            ],
          ),
          const SizedBox(height: 24),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _title,
            builder: (context, value, _) => FilledButton(
              onPressed: value.text.trim().isEmpty ? null : _save,
              child: const Text('Save'),
            ),
          ),
          if (!_isNew) ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _delete,
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete'),
            ),
          ],
        ],
      ),
    );
  }
}
